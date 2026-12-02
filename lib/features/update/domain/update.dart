import 'package:meta/meta.dart';

import 'app_version.dart';

/// Release mais novo publicado (RNF-07).
@immutable
class UpdateInfo {
  const UpdateInfo({
    required this.version,
    required this.apkUrl,
    required this.sizeBytes,
    this.sha256,
  });

  final AppVersion version;
  final String apkUrl;
  final int sizeBytes;

  /// SHA-256 do APK em hexadecimal minúsculo; `null` se o release não o
  /// publicou (a instalação segue sem conferir).
  final String? sha256;

  @override
  bool operator ==(Object other) =>
      other is UpdateInfo &&
      other.version == version &&
      other.apkUrl == apkUrl &&
      other.sizeBytes == sizeBytes &&
      other.sha256 == sha256;

  @override
  int get hashCode => Object.hash(version, apkUrl, sizeBytes, sha256);
}

/// Por que a consulta ao último release falhou.
enum UpdateCheckFailure {
  /// Sem conexão, tempo esgotado ou erro de rede.
  network,

  /// O GitHub limitou as consultas (HTTP 403/429).
  rateLimited,

  /// Resposta que o app não entende.
  invalidResponse,
}

class UpdateCheckException implements Exception {
  const UpdateCheckException(this.failure, [this.detail]);

  final UpdateCheckFailure failure;
  final String? detail;

  @override
  String toString() => 'UpdateCheckException($failure, $detail)';
}

/// Onde os releases são publicados.
abstract interface class UpdateSource {
  /// Último release publicado, ou `null` se não há (ou se ele não tem versão
  /// nem APK utilizáveis). Lança [UpdateCheckException] se a consulta falhar.
  Future<UpdateInfo?> latest();
}

enum InstallPhase {
  /// Baixando o APK; [InstallProgress.percent] vai de 0 a 100.
  downloading,

  /// O instalador do Android foi aberto.
  installing,

  /// O Android não deixou instalar (falta "Instalar apps desconhecidos").
  permissionDenied,

  /// Falha ao baixar, conferir ou abrir o APK.
  failed,

  /// A pessoa cancelou o download.
  canceled,
}

@immutable
class InstallProgress {
  const InstallProgress(this.phase, {this.percent = 0, this.message});

  final InstallPhase phase;
  final int percent;
  final String? message;
}

/// Baixa o APK e abre o instalador do Android.
abstract interface class UpdateInstaller {
  /// Eventos até um estado final (`installing`, `permissionDenied`, `failed`
  /// ou `canceled`); o stream fecha depois dele.
  Stream<InstallProgress> install(UpdateInfo info);

  Future<void> cancel();
}

/// Preferências do aparelho para a checagem automática (fora do backup).
abstract interface class UpdateSettings {
  Future<DateTime?> lastCheckAt();

  Future<void> setLastCheckAt(DateTime at);
}

/// Resultado de uma checagem.
sealed class UpdateCheckResult {
  const UpdateCheckResult();
}

class UpToDate extends UpdateCheckResult {
  const UpToDate();
}

class UpdateAvailable extends UpdateCheckResult {
  const UpdateAvailable(this.info);

  final UpdateInfo info;
}

class UpdateCheckFailed extends UpdateCheckResult {
  const UpdateCheckFailed(this.failure);

  final UpdateCheckFailure failure;
}

/// Consulta [source] e compara com a versão [installed]. Só há atualização se
/// o release for **mais novo** que a versão instalada.
Future<UpdateCheckResult> checkForUpdate(
  UpdateSource source,
  AppVersion installed,
) async {
  try {
    final info = await source.latest();
    if (info == null || !(info.version > installed)) return const UpToDate();
    return UpdateAvailable(info);
  } on UpdateCheckException catch (e) {
    return UpdateCheckFailed(e.failure);
  }
}

/// A checagem automática roda no máximo uma vez a cada 24 horas.
const autoCheckInterval = Duration(hours: 24);

bool shouldAutoCheck(DateTime? lastCheckAt, DateTime now) =>
    lastCheckAt == null || now.difference(lastCheckAt) >= autoCheckInterval;
