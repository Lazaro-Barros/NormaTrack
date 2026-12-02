import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../core/providers.dart';
import '../domain/app_version.dart';
import '../domain/update.dart';
import 'update_providers.dart';

/// `23,6 MB`, com vírgula decimal.
String formatMegabytes(int bytes) =>
    '${(bytes / (1024 * 1024)).toStringAsFixed(1).replaceAll('.', ',')} MB';

/// Mensagem pt-BR de cada falha da consulta.
String updateCheckFailureMessage(UpdateCheckFailure failure) =>
    switch (failure) {
      UpdateCheckFailure.network =>
        'Sem conexão. Verifique a internet e tente de novo.',
      UpdateCheckFailure.rateLimited =>
        'O GitHub limitou as consultas. Tente de novo mais tarde.',
      UpdateCheckFailure.invalidResponse =>
        'Não foi possível verificar a atualização.',
    };

/// Oferece a atualização: confirmação, download com progresso e instalador do
/// Android. Se o download falhar ou faltar a permissão, oferece tentar de novo.
Future<void> offerUpdate(
  BuildContext context, {
  required UpdateInfo info,
  required AppVersion installed,
  required UpdateInstaller installer,
}) async {
  final size = info.sizeBytes > 0
      ? 'Vamos baixar ${formatMegabytes(info.sizeBytes)} e '
      : 'Vamos ';
  var confirmed = await showConfirmDialog(
    context,
    title: 'Versão ${info.version} disponível',
    message:
        'Você está na versão $installed. ${size}abrir o instalador do '
        'Android. Seus dados são mantidos.',
    confirmLabel: 'Atualizar',
    dismissLabel: 'Agora não',
  );
  while (confirmed) {
    if (!context.mounted) return;
    final phase = await showDialog<InstallPhase>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _DownloadDialog(info: info, installer: installer),
    );
    if (!context.mounted) return;
    final retry = switch (phase) {
      InstallPhase.permissionDenied => (
        'Permita a instalação',
        'Para atualizar, permita que o NormaTrack instale apps nas '
            'configurações do Android e tente de novo.',
      ),
      InstallPhase.failed => (
        'Não foi possível atualizar',
        'O download ou a instalação falhou. Verifique a conexão e tente de '
            'novo.',
      ),
      _ => null,
    };
    if (retry == null) return;
    confirmed = await showConfirmDialog(
      context,
      title: retry.$1,
      message: retry.$2,
      confirmLabel: 'Tentar de novo',
      dismissLabel: 'Fechar',
    );
  }
}

/// Checagem ao abrir o app: no máximo uma vez a cada 24 horas, em silêncio se
/// falhar. Mostra o diálogo só se houver versão mais nova.
Future<void> autoCheckForUpdate(
  WidgetRef ref,
  BuildContext? Function() currentContext,
) async {
  final settings = ref.read(updateSettingsProvider);
  final now = ref.read(clockProvider)();
  try {
    if (!shouldAutoCheck(await settings.lastCheckAt(), now)) return;
    final installed = await ref.read(installedVersionProvider.future);
    final result = await checkForUpdate(
      ref.read(updateSourceProvider),
      installed,
    );
    if (result is UpdateCheckFailed) return;
    await settings.setLastCheckAt(now);
    final context = currentContext();
    if (result is UpdateAvailable && context != null && context.mounted) {
      await offerUpdate(
        context,
        info: result.info,
        installed: installed,
        installer: ref.read(updateInstallerProvider),
      );
    }
  } on Object catch (e) {
    debugPrint('Checagem automática de atualização falhou: $e');
  }
}

class _DownloadDialog extends StatefulWidget {
  const _DownloadDialog({required this.info, required this.installer});

  final UpdateInfo info;
  final UpdateInstaller installer;

  @override
  State<_DownloadDialog> createState() => _DownloadDialogState();
}

class _DownloadDialogState extends State<_DownloadDialog> {
  StreamSubscription<InstallProgress>? _subscription;
  int _percent = 0;
  bool _canceling = false;

  @override
  void initState() {
    super.initState();
    _subscription = widget.installer
        .install(widget.info)
        .listen(
          _onProgress,
          onError: (Object e) {
            debugPrint('Falha na atualização: $e');
            _finish(InstallPhase.failed);
          },
          onDone: () => _finish(InstallPhase.failed),
        );
  }

  void _onProgress(InstallProgress progress) {
    if (progress.phase == InstallPhase.downloading) {
      setState(() => _percent = progress.percent);
    } else {
      _finish(progress.phase);
    }
  }

  void _finish(InstallPhase phase) {
    final subscription = _subscription;
    _subscription = null;
    unawaited(subscription?.cancel());
    if (mounted) Navigator.of(context).pop(phase);
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text('Baixando a versão ${widget.info.version}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: _percent > 0 ? _percent / 100 : null,
            ),
            const SizedBox(height: AppSpacing.md),
            Text('$_percent%', style: AppTypography.tabular(text.bodyMedium)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _canceling
                ? null
                : () {
                    setState(() => _canceling = true);
                    unawaited(widget.installer.cancel());
                  },
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }
}
