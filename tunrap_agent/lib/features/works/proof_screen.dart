import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/db/app_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/files.dart';
import '../../l10n/app_localizations.dart';
import 'work_proof_repository.dart';
import 'work_proof_checklist.dart';
import 'works_providers.dart';
import 'works_screen.dart' show statusBadge;

class ProofScreen extends ConsumerStatefulWidget {
  const ProofScreen({super.key, required this.proofId});
  final String proofId;

  @override
  ConsumerState<ProofScreen> createState() => _ProofScreenState();
}

class _ProofScreenState extends ConsumerState<ProofScreen> {
  bool _busy = false;
  String? _error;

  String _label(AppLocalizations t, String code) => switch (code) {
    'plateau' => t.wPlateau,
    'marquage' => t.wMarquage,
    'panneaux' => t.wPanneaux,
    'eclairage' => t.wEclairage,
    _ => code,
  };

  Widget _afterPhoto(String path) {
    final file = File(path);
    if (!_fileExists(path)) {
      return const Icon(Icons.broken_image_outlined);
    }
    return Image.file(
      file,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.broken_image_outlined),
    );
  }

  bool _fileExists(String path) {
    try {
      return File(path).existsSync();
    } on FileSystemException {
      return false;
    }
  }

  Future<void> _takePhoto(WorkProof w) async {
    if (_busy) return;
    final t = AppLocalizations.of(context)!;
    String? copiedPath;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final x = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (x == null) return;
      final takenAt = DateTime.now();
      copiedPath = await copyToAppDir(x.path, 'proofs');
      final sizeBytes = await File(copiedPath).length();
      await ref
          .read(workProofRepositoryProvider)
          .addAfterPhoto(
            proofId: w.id,
            localPath: copiedPath,
            contentType: x.mimeType,
            sizeBytes: sizeBytes,
            takenAt: takenAt,
          );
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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              cleanupFailed ? t.photoCleanupFailed : t.photoSaveFailed,
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggle(String proofId, String code) async {
    if (_busy) return;
    final t = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(workProofRepositoryProvider)
          .toggleChecklistItem(proofId, code);
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'proof screen',
          context: ErrorDescription('while updating the work proof checklist'),
        ),
      );
      if (mounted) setState(() => _error = t.proofSaveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _send(String proofId) async {
    if (_busy) return;
    final t = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw const WorkProofLocationUnavailableException();
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw const WorkProofLocationUnavailableException();
      }
      final position = await Geolocator.getCurrentPosition();
      await ref
          .read(workProofRepositoryProvider)
          .markReady(
            proofId,
            submittedAt: DateTime.now(),
            latitude: position.latitude,
            longitude: position.longitude,
          );
      if (mounted) context.pop();
    } on WorkProofAfterPhotoMissingException {
      if (mounted) setState(() => _error = t.proofPhotoMissing);
    } on WorkProofLocationUnavailableException {
      if (mounted) setState(() => _error = t.locationDenied);
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'proof screen',
          context: ErrorDescription('while preparing a work proof'),
        ),
      );
      if (mounted) setState(() => _error = t.proofSaveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final async = ref.watch(workProofProvider(widget.proofId));
    return async.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (w) {
        final requiredItems = decodeWorkProofChecklist(w.requiredJson);
        final requiredCodes = requiredItems.map((item) => item.code).toList();
        final checked = (jsonDecode(w.checklistJson) as List)
            .cast<String>()
            .toSet();
        final missingAfterPhoto =
            w.afterPhotoPath != null && !_fileExists(w.afterPhotoPath!);
        final canSend =
            !_busy &&
            !missingAfterPhoto &&
            w.afterPhotoPath != null &&
            w.status == 'toVerify';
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
                              onPressed: w.status == 'toVerify' && !_busy
                                  ? () => _takePhoto(w)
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
                    for (final item in requiredItems)
                      CheckboxListTile(
                        value: checked.contains(item.code),
                        onChanged: w.status == 'toVerify' && !_busy
                            ? (_) => _toggle(w.id, item.code)
                            : null,
                        title: Text(
                          item.labelFor(
                                Localizations.localeOf(context).languageCode,
                              ) ??
                              _label(t, item.code),
                        ),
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (missingAfterPhoto || _error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        _error ?? t.proofPhotoMissing,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  FilledButton.icon(
                    onPressed: canSend ? () => _send(w.id) : null,
                    icon: const Icon(Icons.upload),
                    label: Text(t.sendProof),
                  ),
                ],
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
