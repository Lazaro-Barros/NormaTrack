import 'dart:async';

import 'package:normatrack/features/update/domain/app_version.dart';
import 'package:normatrack/features/update/domain/update.dart';

UpdateInfo fakeRelease([String version = '1.0.1']) => UpdateInfo(
  version: AppVersion.parse(version),
  apkUrl: 'https://example.com/NormaTrack-$version.apk',
  sizeBytes: 24762368,
);

/// Fonte de releases em memória: devolve [info] ou lança [failure].
class FakeUpdateSource implements UpdateSource {
  FakeUpdateSource({this.info, this.failure});

  UpdateInfo? info;
  UpdateCheckFailure? failure;
  int calls = 0;

  @override
  Future<UpdateInfo?> latest() async {
    calls++;
    if (failure case final f?) throw UpdateCheckException(f);
    return info;
  }
}

/// Instalador falso: cada `install` abre um stream que o teste alimenta.
class FakeUpdateInstaller implements UpdateInstaller {
  final installed = <UpdateInfo>[];
  int cancelCalls = 0;
  StreamController<InstallProgress>? controller;

  @override
  Stream<InstallProgress> install(UpdateInfo info) {
    installed.add(info);
    controller = StreamController<InstallProgress>();
    return controller!.stream;
  }

  @override
  Future<void> cancel() async {
    cancelCalls++;
    controller?.add(const InstallProgress(InstallPhase.canceled));
  }

  void emit(InstallProgress progress) => controller!.add(progress);
}

class FakeUpdateSettings implements UpdateSettings {
  FakeUpdateSettings({this.lastCheck});

  DateTime? lastCheck;

  @override
  Future<DateTime?> lastCheckAt() async => lastCheck;

  @override
  Future<void> setLastCheckAt(DateTime at) async => lastCheck = at;
}
