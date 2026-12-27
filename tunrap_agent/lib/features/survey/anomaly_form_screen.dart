import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/domain/anomaly_type.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/files.dart';
import '../../core/utils/pk.dart';
import '../../l10n/app_localizations.dart';
import '../auth/session.dart';
import 'anomaly_draft.dart';

class AnomalyFormScreen extends ConsumerStatefulWidget {
  const AnomalyFormScreen({super.key, required this.draft});
  final AnomalyDraft draft;

  @override
  ConsumerState<AnomalyFormScreen> createState() => _AnomalyFormScreenState();
}

class _AnomalyFormScreenState extends ConsumerState<AnomalyFormScreen> {
  late AnomalyType _type = widget.draft.type ?? AnomalyType.fishtail;
  String _side = 'right';
  String _severity = 'medium';
  final _comment = TextEditingController();
  final _photos = <_PendingPhoto>[];
  bool _saving = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _addPhoto() async {
    final t = AppLocalizations.of(context)!;
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (x == null || !mounted) return;
      setState(() => _photos.add(_PendingPhoto(x, DateTime.now())));
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'anomaly form',
          context: ErrorDescription('while capturing an anomaly photo'),
        ),
      );
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.photoSaveFailed)));
      }
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final t = AppLocalizations.of(context)!;
    final d = widget.draft;
    final db = ref.read(databaseProvider);
    final copiedPhotos = <_StoredPhoto>[];
    final copiedPaths = <String>[];
    var saved = false;
    try {
      for (final photo in _photos) {
        final path = await copyToAppDir(photo.file.path, 'photos');
        copiedPaths.add(path);
        copiedPhotos.add(_StoredPhoto(photo, path, await File(path).length()));
      }

      final photoPaths = copiedPhotos.map((photo) => photo.path).toList();
      await db.transaction(() async {
        final anomalyId = await db
            .into(db.anomalies)
            .insert(
              AnomaliesCompanion.insert(
                missionId: d.missionId,
                surveyId: Value(d.surveyId),
                segmentIndex: d.segmentIndex,
                pk: d.pk,
                type: _type.code,
                side: Value(_side),
                severity: Value(_severity),
                comment: Value(_comment.text.trim()),
                photosJson: Value(jsonEncode(photoPaths)),
                source: 'manual',
                validatedBy: ref.read(sessionProvider) ?? '',
                createdAt: DateTime.now(),
              ),
            );
        for (final photo in copiedPhotos) {
          final photoId = await db
              .into(db.photos)
              .insert(
                PhotosCompanion.insert(
                  localPath: photo.path,
                  contentType: Value(photo.pending.file.mimeType),
                  sizeBytes: Value(photo.sizeBytes),
                  takenAt: Value(photo.pending.takenAt),
                ),
              );
          await db
              .into(db.anomalyPhotos)
              .insert(
                AnomalyPhotosCompanion.insert(
                  anomalyId: anomalyId,
                  photoId: photoId,
                ),
              );
        }
      });
      saved = true;
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'anomaly form',
          context: ErrorDescription('while saving a manual anomaly'),
        ),
      );
      final cleanupFailed = await removeUncommittedPhotoFiles(copiedPaths);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              cleanupFailed ? t.photoCleanupFailed : t.saveAnomalyFailed,
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
    if (saved && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final d = widget.draft;

    Widget label(String s) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(
        s,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.anomalyTitle),
            Text(
              'PK ${formatPk(d.pk)} · ${t.segmentsWord} ${d.segmentIndex + 1} · ${t.savedOfflineHint}',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          label(t.typeLabel),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in AnomalyType.values)
                ChoiceChip(
                  label: Text(type.label(lang)),
                  selected: _type == type,
                  onSelected: (_) => setState(() => _type = type),
                ),
            ],
          ),
          label(t.sideLabel),
          SegmentedButton<String>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: 'right', label: Text(t.sideRight)),
              ButtonSegment(value: 'left', label: Text(t.sideLeft)),
              ButtonSegment(value: 'median', label: Text(t.sideMedian)),
            ],
            selected: {_side},
            onSelectionChanged: (s) => setState(() => _side = s.first),
          ),
          label(t.severityLabel),
          SegmentedButton<String>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: 'low', label: Text(t.sevLow)),
              ButtonSegment(value: 'medium', label: Text(t.sevMedium)),
              ButtonSegment(value: 'high', label: Text(t.sevHigh)),
            ],
            selected: {_severity},
            onSelectionChanged: (s) => setState(() => _severity = s.first),
            style: SegmentedButton.styleFrom(
              selectedBackgroundColor: _severity == 'high'
                  ? Colors.red
                  : AppColors.indigo,
              selectedForegroundColor: Colors.white,
            ),
          ),
          label(t.commentLabel),
          TextField(
            controller: _comment,
            maxLines: 3,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          label('${t.photosWord} (${_photos.length})'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in _photos)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    File(p.file.path),
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image_outlined),
                  ),
                ),
              InkWell(
                key: const ValueKey('anomaly_add_photo'),
                onTap: _saving ? null : _addPhoto,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.add_a_photo_outlined),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.check),
            label: Text(t.saveAnomaly),
          ),
        ),
      ),
    );
  }
}

class _PendingPhoto {
  const _PendingPhoto(this.file, this.takenAt);

  final XFile file;
  final DateTime takenAt;
}

class _StoredPhoto {
  const _StoredPhoto(this.pending, this.path, this.sizeBytes);

  final _PendingPhoto pending;
  final String path;
  final int sizeBytes;
}
