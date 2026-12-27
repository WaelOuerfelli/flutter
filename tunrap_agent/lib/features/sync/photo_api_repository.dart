import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../core/api/api_client.dart';
import '../../core/api/api_providers.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

const defaultMaxPhotoBytes = 10 * 1024 * 1024;

class PhotoUploadValidationException implements Exception {
  const PhotoUploadValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class PhotoApiRepository {
  PhotoApiRepository(
    this._db,
    this._api, {
    this.maxPhotoBytes = defaultMaxPhotoBytes,
  });

  final AppDatabase _db;
  final ApiClient _api;
  final int maxPhotoBytes;

  Future<void> uploadAnomalyPhotos(int anomalyId) async {
    final links = await (_db.select(
      _db.anomalyPhotos,
    )..where((row) => row.anomalyId.equals(anomalyId))).get();
    for (final link in links) {
      await uploadPhoto(link.photoId);
    }
  }

  Future<void> uploadProofPhotos(String workProofId) async {
    final links = await (_db.select(
      _db.proofPhotos,
    )..where((row) => row.workProofId.equals(workProofId))).get();
    for (final link in links) {
      await uploadPhoto(link.photoId);
    }
  }

  Future<void> uploadPhoto(int localPhotoId) async {
    final photo = await (_db.select(
      _db.photos,
    )..where((row) => row.id.equals(localPhotoId))).getSingleOrNull();
    if (photo == null) {
      throw PhotoUploadValidationException(
        'Photo locale $localPhotoId introuvable.',
      );
    }
    if (photo.uploadStatus == 'uploaded') return;

    final file = File(photo.localPath);
    if (!await file.exists()) {
      throw PhotoUploadValidationException(
        'Le fichier photo est absent : ${photo.localPath}',
      );
    }
    final bytes = await file.readAsBytes();
    if (bytes.length > maxPhotoBytes) {
      throw PhotoUploadValidationException(
        'Photo trop volumineuse : ${bytes.length} octets (limite $maxPhotoBytes).',
      );
    }
    final contentType = _validatedContentType(photo.contentType, bytes);
    if ((photo.latitude == null) != (photo.longitude == null)) {
      throw const PhotoUploadValidationException(
        'Latitude et longitude doivent être présentes ensemble.',
      );
    }
    final takenAt = photo.takenAt;
    if (takenAt == null) {
      throw const PhotoUploadValidationException(
        'La date de prise de vue est obligatoire pour transmettre la photo.',
      );
    }

    final fields = <String, String>{
      'id': photo.clientUuid,
      'taken_at': takenAt.toUtc().toIso8601String(),
      if (photo.longitude != null) 'longitude': '${photo.longitude}',
      if (photo.latitude != null) 'latitude': '${photo.latitude}',
      if (photo.stage != null) 'stage': photo.stage!,
    };
    final response = ApiClient.objectMap(
      await _api.postMultipart(
        path: '/api/v1/me/photos',
        fileField: 'file',
        filePath: photo.localPath,
        filename: p.basename(photo.localPath),
        contentType: contentType,
        fields: fields,
      ),
      'photo upload response',
    );
    if (ApiClient.requiredString(response, 'id') != photo.clientUuid) {
      throw const FormatException('Photo upload returned a different UUID.');
    }
    final returnedSize = response['size_bytes'];
    if (returnedSize is! int || returnedSize != bytes.length) {
      throw const FormatException('Photo upload returned an invalid size.');
    }

    final changed =
        await (_db.update(_db.photos)..where(
              (row) =>
                  row.id.equals(localPhotoId) &
                  row.clientUuid.equals(photo.clientUuid) &
                  row.uploadStatus.isNotValue('uploaded'),
            ))
            .write(const PhotosCompanion(uploadStatus: Value('uploaded')));
    if (changed != 1) {
      throw StateError('Photo $localPhotoId changed during its upload.');
    }
  }

  String _validatedContentType(String? declared, List<int> bytes) {
    final jpeg =
        bytes.length >= 3 &&
        bytes[0] == 0xff &&
        bytes[1] == 0xd8 &&
        bytes[2] == 0xff;
    const pngSignature = [0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a];
    final png =
        bytes.length >= pngSignature.length &&
        List<int>.generate(pngSignature.length, (index) => bytes[index])
            .asMap()
            .entries
            .every((entry) => entry.value == pngSignature[entry.key]);
    final detected = jpeg
        ? 'image/jpeg'
        : png
        ? 'image/png'
        : null;
    if (detected == null) {
      throw const PhotoUploadValidationException(
        'Seuls les fichiers JPEG et PNG sont acceptés; convertir HEIC en JPEG avant envoi.',
      );
    }
    final normalized = declared?.split(';').first.trim().toLowerCase();
    if (normalized != null &&
        normalized.isNotEmpty &&
        normalized != detected &&
        !(normalized == 'image/jpg' && detected == 'image/jpeg')) {
      throw const PhotoUploadValidationException(
        'Le type MIME déclaré ne correspond pas au contenu du fichier.',
      );
    }
    return detected;
  }
}

final photoApiRepositoryProvider = Provider<PhotoApiRepository>(
  (ref) => PhotoApiRepository(
    ref.watch(databaseProvider),
    ref.watch(apiClientProvider),
  ),
);
