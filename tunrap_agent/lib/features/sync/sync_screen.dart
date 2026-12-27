import 'dart:async';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';

import '../../core/db/app_database.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/format.dart';
import '../../l10n/app_localizations.dart';
import 'mock_transport.dart';
import 'sync_providers.dart';

class SyncScreen extends ConsumerStatefulWidget {
  const SyncScreen({super.key});

  @override
  ConsumerState<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends ConsumerState<SyncScreen> {
  bool _running = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Rafraîchit la file d'envoi régulièrement (nouvelles anomalies, vidéos...).
    Future.microtask(_collectSafely);
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_running) unawaited(_collectSafely());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _collectSafely() async {
    if (!mounted) return;
    try {
      await ref.read(syncServiceProvider).collect();
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'sync screen',
          context: ErrorDescription('while collecting local sync items'),
        ),
      );
    }
  }

  Future<void> _run() async {
    setState(() => _running = true);
    final t = AppLocalizations.of(context)!;
    try {
      final ok = await ref.read(syncServiceProvider).run();
      if (ok) {
        await const FlutterSecureStorage().write(
          key: kLastSyncKey,
          value: DateTime.now().toIso8601String(),
        );
        ref.invalidate(lastSyncProvider);
      } else if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.syncFailed)));
      }
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'sync screen',
          context: ErrorDescription('while running local synchronization'),
        ),
      );
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.syncFailed)));
      }
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  String _kindLabel(AppLocalizations t, String kind) => switch (kind) {
    'video' => t.kindVideo,
    'anomalies' => t.kindAnomalies,
    'radar' => t.kindRadar,
    'track' => t.kindTrack,
    'proof' => t.kindProof,
    _ => kind,
  };

  IconData _kindIcon(String kind) => switch (kind) {
    'video' => Icons.videocam_outlined,
    'anomalies' => Icons.report_gmailerrorred_outlined,
    'radar' => Icons.speed,
    'track' => Icons.route_outlined,
    'proof' => Icons.fact_check_outlined,
    _ => Icons.upload_file,
  };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final items = ref.watch(syncItemsProvider).value ?? const <SyncItem>[];
    final online = ref.watch(onlineProvider).value ?? true;
    final last = ref.watch(lastSyncProvider).value;

    final total = items.fold<int>(0, (s, i) => s + i.totalBytes);
    final sent = items.fold<int>(
      0,
      (s, i) => s + (i.status == 'sent' ? i.totalBytes : i.sentBytes),
    );
    final pct = total == 0 ? 1.0 : sent / total;
    final anyFailed = items.any((i) => i.status == 'failed');
    final pendingItems = items.where((i) => i.status != 'sent').length;
    final shown = ([...items]..sort((a, b) => b.id.compareTo(a.id))).take(12);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            t.syncTitle,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          Text(
            t.syncSubtitle,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  SizedBox(
                    width: 96,
                    height: 96,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 96,
                          height: 96,
                          child: CircularProgressIndicator(
                            value: pct,
                            strokeWidth: 8,
                            color: anyFailed ? Colors.red : AppColors.indigo,
                            backgroundColor: AppColors.border,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${(pct * 100).round()}%',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              t.pendingWord,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: (online ? Colors.green : Colors.orange)
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            online ? t.onlineBadge : t.offlineBadge,
                            style: TextStyle(
                              fontSize: 11,
                              color: online ? Colors.green : Colors.orange,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${fmtBytes(total - sent)} ${t.toSendLabel}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        if (last != null)
                          Text(
                            '${t.lastSyncLabel} : ${DateFormat.Hm().format(last)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (anyFailed)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.red),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${t.connLost} · ${(pct * 100).round()}%',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.red,
                          ),
                        ),
                        Text(
                          t.connLostMsg,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          Text(
            t.queueTitle,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 6),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(t.nothingToSend)),
            ),
          for (final i in shown)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(_kindIcon(i.kind), color: AppColors.indigo),
                title: Text(_kindLabel(t, i.kind)),
                subtitle: i.detail.isEmpty
                    ? null
                    : Text(
                        i.detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                trailing: i.status == 'sent'
                    ? Text(
                        t.sentLabel,
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                        ),
                      )
                    : Text(
                        '${fmtBytes(i.totalBytes)}${i.sentBytes > 0 ? ' · ${(i.sentBytes * 100 ~/ i.totalBytes)}%' : ''}',
                        style: TextStyle(
                          fontSize: 12,
                          color: i.status == 'failed'
                              ? Colors.red
                              : Colors.black54,
                        ),
                      ),
              ),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: (online && !_running && pendingItems > 0) ? _run : null,
            icon: _running
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: Text(anyFailed ? t.retryBtn : t.syncBtn),
          ),
          if (kDebugMode)
            TextButton(
              onPressed: () => MockTransport.dropAt = 0.6,
              child: const Text('DEBUG · Simuler une coupure à 60 %'),
            ),
        ],
      ),
    );
  }
}
