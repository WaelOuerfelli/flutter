import 'dart:io';

import 'package:camera/camera.dart' show XFile;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:tusc/tusc.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_providers.dart';
import '../../core/api/field_dtos.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import 'sync_queue_repository.dart';

class VideoApiRepository {
  VideoApiRepository(
    this._db,
    this._api, {
    this.supportDirectory,
    this.tusHttpClient,
    this.tusCache,
  });

  final AppDatabase _db;
  final ApiClient _api;
  final Directory? supportDirectory;
  final http.Client? tusHttpClient;
  final TusCache? tusCache;

  Future<void> upload(SyncItem item, void Function(int sent) onProgress) async {
    final surveyLocalId = item.surveyLocalId;
    final path = item.filePath;
    if (surveyLocalId == null || path == null) {
      throw StateError('Video sync item ${item.id} has no Survey or file.');
    }
    final rawSnapshot = item.sourceSnapshotJson;
    final snapshotSurveys = rawSnapshot == null
        ? null
        : SyncSourceSnapshot.decode(rawSnapshot).sources['surveys'];
    if (snapshotSurveys == null || !snapshotSurveys.contains(surveyLocalId)) {
      throw StateError(
        'Video sync item ${item.id} has no matching Survey manifest.',
      );
    }
    final survey = await (_db.select(
      _db.surveys,
    )..where((row) => row.id.equals(surveyLocalId))).getSingleOrNull();
    if (survey == null || survey.syncStatus != 'sent') {
      throw StateError(
        'Video for Survey $surveyLocalId cannot upload before Survey sync.',
      );
    }
    final file = File(path);
    if (!await file.exists()) {
      throw FileSystemException('Queued video is missing.', path);
    }
    final sizeBytes = await file.length();
    if (sizeBytes <= 0 || sizeBytes != item.totalBytes) {
      throw StateError('Queued video size changed after it was captured.');
    }
    final contentType = _contentType(path);
    final filename = p.basename(path);
    final cache =
        tusCache ??
        TusPersistentCache(
          (supportDirectory ?? await getApplicationSupportDirectory()).path,
        );

    for (var attempt = 0; attempt < 3; attempt++) {
      final authorization = await _authorize(
        survey.clientUuid,
        VideoUploadRequestDto(
          sizeBytes: sizeBytes,
          contentType: contentType,
          filename: filename,
        ),
      );
      if (authorization == null) return;
      if (authorization.surveyId != survey.clientUuid) {
        throw const FormatException(
          'Video authorization has a different Survey UUID.',
        );
      }
      if (sizeBytes > authorization.maxSizeBytes) {
        throw StateError(
          'Video exceeds the authorized size limit of ${authorization.maxSizeBytes} bytes.',
        );
      }

      final client = _SurveyTusClient(
        fingerprintKey: '${survey.clientUuid}:$path:$sizeBytes',
        url: authorization.uploadUrl.toString(),
        file: XFile(path),
        metadata: authorization.uploadMetadata,
        cache: cache,
        httpClient: tusHttpClient,
      );
      var completed = false;
      try {
        await client.startUpload(
          onProgress: (sent, _, _) => onProgress(sent),
          onComplete: (_) => completed = true,
        );
      } finally {
        client.close();
      }
      if (!completed) {
        throw StateError('The tus client stopped before the video completed.');
      }

      if (attempt < 2) {
        await Future<void>.delayed(Duration(seconds: attempt == 0 ? 2 : 5));
      }
    }
    if (await _authorize(
          survey.clientUuid,
          VideoUploadRequestDto(
            sizeBytes: sizeBytes,
            contentType: contentType,
            filename: filename,
          ),
        ) ==
        null) {
      return;
    }
    throw StateError(
      'The video upload finished, but the backend did not confirm receipt after three checks.',
    );
  }

  Future<VideoUploadAuthorizationDto?> _authorize(
    String surveyUuid,
    VideoUploadRequestDto request,
  ) async {
    try {
      final response = ApiClient.objectMap(
        await _api.postJson(
          '/api/v1/me/surveys/$surveyUuid/video-upload',
          body: request.toJson(),
        ),
        'video upload authorization',
      );
      return VideoUploadAuthorizationDto.fromJson(response);
    } on ApiException catch (error) {
      if (error.statusCode == 409 && error.code == 'video_already_uploaded') {
        return null;
      }
      rethrow;
    }
  }

  String _contentType(String path) => switch (p.extension(path).toLowerCase()) {
    '.mp4' || '.m4v' => 'video/mp4',
    '.mov' => 'video/quicktime',
    '.webm' => 'video/webm',
    _ => throw FormatException(
      'Unsupported video extension "${p.extension(path)}".',
    ),
  };
}

class _SurveyTusClient extends TusClient {
  _SurveyTusClient({
    required this.fingerprintKey,
    required super.url,
    required super.file,
    required super.metadata,
    required super.cache,
    required super.httpClient,
  }) : super(
         chunkSize: 5 * 1024 * 1024,
         timeout: const Duration(seconds: 180),
         retryDelays: const [
           Duration(seconds: 2),
           Duration(seconds: 5),
           Duration(seconds: 15),
           Duration(seconds: 30),
         ],
       );

  final String fingerprintKey;

  @override
  String generateFingerprint() => fingerprintKey;
}

final videoApiRepositoryProvider = Provider<VideoApiRepository>(
  (ref) => VideoApiRepository(
    ref.watch(databaseProvider),
    ref.watch(apiClientProvider),
  ),
);
