import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../data/github_update_source.dart';
import '../data/ota_update_installer.dart';
import '../data/shared_prefs_update_settings.dart';
import '../domain/app_version.dart';
import '../domain/update.dart';

/// Onde os releases são publicados. Sobrescrito nos testes.
final updateSourceProvider = Provider<UpdateSource>(
  (ref) => GithubUpdateSource(),
);

/// Baixa e instala o APK. Sobrescrito nos testes.
final updateInstallerProvider = Provider<UpdateInstaller>(
  (ref) => OtaUpdateInstaller(),
);

/// Preferências da checagem automática. Sobrescrito nos testes.
final updateSettingsProvider = Provider<UpdateSettings>(
  (ref) => SharedPrefsUpdateSettings(),
);

/// Versão instalada (`versionName` do APK). Sobrescrito nos testes.
final installedVersionProvider = FutureProvider<AppVersion>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return AppVersion.parse(info.version);
});
