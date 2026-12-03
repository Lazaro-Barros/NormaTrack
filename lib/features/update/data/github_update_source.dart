import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../domain/app_version.dart';
import '../domain/update.dart';

/// Repositório (público) onde os releases saem. [docs/08-distribuicao.md]
const updateRepository = 'Lazaro-Barros/NormaTrack';

/// Nome do manifesto publicado em todo release pelo `tool/release.sh`.
const updateManifestName = 'update.json';

/// Lê o `update.json` do último release pelo link
/// `github.com/<repo>/releases/latest/download/update.json`.
///
/// Esse link redireciona para o arquivo do release mais novo e, ao contrário
/// da API (`api.github.com`), não entra no limite de 60 consultas por hora
/// por IP, que se esgota em redes móveis com IP compartilhado.
class GithubUpdateSource implements UpdateSource {
  GithubUpdateSource({
    this.repository = updateRepository,
    Uri? base,
    this.timeout = const Duration(seconds: 10),
    HttpClient Function()? clientFactory,
  }) : base = base ?? Uri.parse('https://github.com'),
       _clientFactory = clientFactory ?? HttpClient.new;

  final String repository;
  final Uri base;
  final Duration timeout;
  final HttpClient Function() _clientFactory;

  Uri get manifestUrl =>
      base.resolve('/$repository/releases/latest/download/$updateManifestName');

  /// Pasta de downloads de uma tag: `<base>/<repo>/releases/download/<tag>/`.
  Uri downloadDir(String tag) =>
      base.resolve('/$repository/releases/download/$tag/');

  @override
  Future<UpdateInfo?> latest() async {
    final client = _clientFactory()..connectionTimeout = timeout;
    try {
      final body = await _get(client, manifestUrl);
      if (body == null) return null;
      return parseUpdateManifest(body, downloadDir: downloadDir);
    } on UpdateCheckException {
      rethrow;
    } on TimeoutException catch (e) {
      throw UpdateCheckException(UpdateCheckFailure.network, '$e');
    } on IOException catch (e) {
      throw UpdateCheckException(UpdateCheckFailure.network, '$e');
    } finally {
      client.close(force: true);
    }
  }

  /// Corpo da resposta (segue os redirecionamentos); `null` se 404 (ainda não
  /// há release ou ele não tem `update.json`).
  Future<String?> _get(HttpClient client, Uri url) async {
    final request = await client.getUrl(url).timeout(timeout);
    request.headers.set(HttpHeaders.userAgentHeader, 'NormaTrack');
    final response = await request.close().timeout(timeout);
    if (response.statusCode == HttpStatus.notFound) {
      await response.drain<void>();
      return null;
    }
    if (response.statusCode == HttpStatus.forbidden ||
        response.statusCode == HttpStatus.tooManyRequests) {
      await response.drain<void>();
      throw const UpdateCheckException(UpdateCheckFailure.rateLimited);
    }
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      throw UpdateCheckException(
        UpdateCheckFailure.invalidResponse,
        'HTTP ${response.statusCode}',
      );
    }
    return response.transform(utf8.decoder).join().timeout(timeout);
  }
}

final _apkName = RegExp(r'^[A-Za-z0-9._-]+\.apk$');
final _sha256 = RegExp(r'^[0-9a-fA-F]{64}$');

/// Interpreta o `update.json`:
///
/// ```json
/// {"version": "1.0.6", "apk": "NormaTrack-1.0.6.apk",
///  "size": 25690112, "sha256": "<64 hex>"}
/// ```
///
/// O APK é baixado de `downloadDir('v<version>')`. `null` se a versão não é
/// `X.Y.Z` ou se falta o nome do APK. Lança [UpdateCheckException] se o JSON
/// não for um objeto válido.
UpdateInfo? parseUpdateManifest(
  String body, {
  required Uri Function(String tag) downloadDir,
}) {
  final Object? json;
  try {
    json = jsonDecode(body);
  } on FormatException catch (e) {
    throw UpdateCheckException(UpdateCheckFailure.invalidResponse, '$e');
  }
  if (json is! Map<String, Object?>) {
    throw const UpdateCheckException(UpdateCheckFailure.invalidResponse);
  }
  final rawVersion = json['version'];
  final apk = json['apk'];
  if (rawVersion is! String || apk is! String) return null;
  final version = AppVersion.tryParse(rawVersion);
  if (version == null || !_apkName.hasMatch(apk)) return null;
  final size = json['size'];
  final sha = json['sha256'];
  return UpdateInfo(
    version: version,
    apkUrl: downloadDir('v$version').resolve(apk).toString(),
    sizeBytes: size is int ? size : 0,
    // TODO(RNF-07): suposição — sem o hash, a instalação segue sem conferir.
    sha256: sha is String && _sha256.hasMatch(sha) ? sha.toLowerCase() : null,
  );
}
