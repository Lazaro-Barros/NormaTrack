import 'dart:async';

import 'package:ota_update/ota_update.dart';

import '../domain/update.dart';

/// Baixa o APK e abre o instalador do Android com o `ota_update`.
class OtaUpdateInstaller implements UpdateInstaller {
  OtaUpdate? _current;

  @override
  Stream<InstallProgress> install(UpdateInfo info) {
    // Uma instância nova por tentativa: o plugin guarda o stream da primeira
    // chamada e não refaz o download na segunda.
    final ota = _current = OtaUpdate();
    return _map(
      ota.execute(
        info.apkUrl,
        destinationFilename: 'NormaTrack-${info.version}.apk',
        sha256checksum: info.sha256,
      ),
    );
  }

  Stream<InstallProgress> _map(Stream<OtaEvent> events) async* {
    await for (final event in events) {
      final progress = mapOtaEvent(event.status, event.value);
      if (progress == null) continue;
      yield progress;
      if (progress.phase != InstallPhase.downloading) return;
    }
  }

  @override
  Future<void> cancel() async => _current?.cancel();
}

/// Traduz um evento do plugin. `null` para os que não mudam nada na tela.
InstallProgress? mapOtaEvent(OtaStatus status, String? value) {
  switch (status) {
    case OtaStatus.DOWNLOADING:
      final percent = int.tryParse(value ?? '') ?? 0;
      return InstallProgress(
        InstallPhase.downloading,
        percent: percent.clamp(0, 100),
      );
    case OtaStatus.INSTALLING:
    case OtaStatus.INSTALLATION_DONE:
      return const InstallProgress(InstallPhase.installing);
    case OtaStatus.PERMISSION_NOT_GRANTED_ERROR:
      return InstallProgress(InstallPhase.permissionDenied, message: value);
    case OtaStatus.CANCELED:
      return const InstallProgress(InstallPhase.canceled);
    case OtaStatus.ALREADY_RUNNING_ERROR:
    case OtaStatus.INSTALLATION_ERROR:
    case OtaStatus.INTERNAL_ERROR:
    case OtaStatus.DOWNLOAD_ERROR:
    case OtaStatus.CHECKSUM_ERROR:
      return InstallProgress(InstallPhase.failed, message: value);
  }
}
