import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/files.dart';
import '../../l10n/app_localizations.dart';
import 'works_providers.dart';
import 'works_screen.dart' show statusBadge;

class ProofScreen extends ConsumerWidget {
  const ProofScreen({super.key, required this.proofId});
  final String proofId;

  String _label(AppLocalizations t, String code) => switch (code) {
    'plateau' => t.wPlateau,
    'marquage' => t.wMarquage,
    'panneaux' => t.wPanneaux,
    'eclairage' => t.wEclairage,
    _ => code,
  };

  Widget _afterPhoto(String path) {
    final file = File(path);
    if (!file.existsSync()) {
      return const Icon(Icons.broken_image_outlined);
    }
    return Image.file(
      file,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.broken_image_outlined),
    );
  }

  Future<void> _takePhoto(
    BuildContext context,
    WidgetRef ref,
    WorkProof w,
  ) async {
    final t = AppLocalizations.of(context)!;
    String? copiedPath;
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (x == null) return;
      final takenAt = DateTime.now();
      copiedPath = await copyToAppDir(x.path, 'proofs');
      final sizeBytes = await File(copiedPath).length();
      final db = ref.read(databaseProvider);
      await db.transaction(() async {
        final photoId = await db
            .into(db.photos)
            .insert(
              PhotosCompanion.insert(
                localPath: copiedPath!,
                contentType: Value(x.mimeType),
                sizeBytes: Value(sizeBytes),
                takenAt: Value(takenAt),
              ),
            );
        await db
            .into(db.proofPhotos)
            .insert(
              ProofPhotosCompanion.insert(workProofId: w.id, photoId: photoId),
            );
        await (db.update(db.workProofs)..where((r) => r.id.equals(w.id))).write(
          WorkProofsCompanion(afterPhotoPath: Value(copiedPath)),
        );
      });
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'proof screen',
          context: ErrorDescription('while saving an after-work photo'),
        ),
      );
      final cleanupFailed = copiedPath == null
          ? false
          : await removeUncommittedPhotoFiles([copiedPath]);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              cleanupFailed ? t.photoCleanupFailed : t.photoSaveFailed,
            ),
          ),
        );
      }
    }
  }

  Future<void> _toggle(WidgetRef ref, WorkProof w, String code) async {
    final checked = (jsonDecode(w.checklistJson) as List)
        .cast<String>()
        .toSet();
    checked.contains(code) ? checked.remove(code) : checked.add(code);
    final db = ref.read(databaseProvider);
    await (db.update(db.workProofs)..where((r) => r.id.equals(w.id))).write(
      WorkProofsCompanion(checklistJson: Value(jsonEncode(checked.toList()))),
    );
  }

  Future<void> _send(BuildContext context, WidgetRef ref, WorkProof w) async {
    final db = ref.read(databaseProvider);
    await (db.update(db.workProofs)..where((r) => r.id.equals(w.id))).write(
      const WorkProofsCompanion(status: Value('ready')),
    );
    if (context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final async = ref.watch(workProofProvider(proofId));
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (w) {
        final requiredCodes = (jsonDecode(w.requiredJson) as List)
            .cast<String>();
        final checked = (jsonDecode(w.checklistJson) as List)
            .cast<String>()
            .toSet();
        final canSend = w.afterPhotoPath != null && w.status == 'toVerify';
        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.proofTitle),
                Text(
                  t.proofRequestedBy,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  title: Text(
                    w.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(w.location),
                  trailing: statusBadge(t, w.status),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _Photo(
                      caption: t.beforeCaption,
                      child: const Icon(
                        Icons.image_outlined,
                        size: 40,
                        color: Colors.black38,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _Photo(
                      caption: t.afterCaption,
                      child: w.afterPhotoPath == null
                          ? IconButton(
                              iconSize: 40,
                              tooltip: t.takePhoto,
                              onPressed: w.status == 'toVerify'
                                  ? () => _takePhoto(context, ref, w)
                                  : null,
                              icon: const Icon(
                                Icons.add_a_photo_outlined,
                                color: AppColors.indigo,
                              ),
                            )
                          : _afterPhoto(w.afterPhotoPath!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '${t.conformityLabel} ${checked.length}/${requiredCodes.length}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 6),
              Card(
                child: Column(
                  children: [
                    for (final code in requiredCodes)
                      CheckboxListTile(
                        value: checked.contains(code),
                        onChanged: w.status == 'toVerify'
                            ? (_) => _toggle(ref, w, code)
                            : null,
                        title: Text(_label(t, code)),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: canSend ? () => _send(context, ref, w) : null,
                icon: const Icon(Icons.upload),
                label: Text(t.sendProof),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.caption, required this.child});
  final String caption;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: ColoredBox(
            color: AppColors.border,
            child: Center(child: child),
          ),
        ),
      ),
      const SizedBox(height: 4),
      Text(caption, style: const TextStyle(fontSize: 11)),
    ],
  );
}
