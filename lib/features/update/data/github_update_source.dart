import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../domain/app_version.dart';
import '../domain/update.dart';

/// Repositório (público) onde os releases saem. [docs/08-distribuicao.md]
const updateRepository = 'Lazaro-Barros/NormaTrack';

/// Lê o último release da API do GitHub (sem autenticação; o repositório é
/// público) e o `.sha256` publicado ao lado do APK.
class GithubUpdateSource implements UpdateSource {
  GithubUpdateSource({
    this.repository = updateRepository,
    Uri? apiBase,
    this.timeout = const Duration(seconds: 10),
    HttpClient Function()? clientFactory,
  }) : apiBase = apiBase ?? Uri.parse('https://api.github.com'),
       _clientFactory = clientFactory ?? HttpClient.new;

  final String repository;
  final Uri apiBase;
  final Duration timeout;
  final HttpClient Function() _clientFactory;

  @override
  Future<UpdateInfo?> latest() async {
    final client = _clientFactory()..connectionTimeout = timeout;
    try {
      final url = apiBase.resolve('/repos/$repository/releases/latest');
      final body = await _get(client, url);
      if (body == null) return null;
      final release = parseLatestRelease(body);
      if (release == null) return null;
      final shaUrl = release.sha256Url;
      String? sha;
      if (shaUrl != null) {
        // TODO(RNF-07): suposição — sem o .sha256 (ou se ele não baixar), a
        // instalação segue sem conferir o arquivo.
        try {
          sha = parseSha256(await _get(client, Uri.parse(shaUrl)) ?? '');
        } on UpdateCheckException {
          sha = null;
        }
      }
      return UpdateInfo(
        version: release.version,
        apkUrl: release.apkUrl,
        sizeBytes: release.sizeBytes,
        sha256: sha,
      );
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

  /// Corpo da resposta; `null` se 404 (ainda não há release).
  Future<String?> _get(HttpClient client, Uri url) async {
    final request = await client.getUrl(url).timeout(timeout);
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json')
      ..set(HttpHeaders.userAgentHeader, 'NormaTrack');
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

/// O que interessa da resposta de `releases/latest`.
class LatestRelease {
  const LatestRelease({
    required this.version,
    required this.apkUrl,
    required this.sizeBytes,
    this.sha256Url,
  });

  final AppVersion version;
  final String apkUrl;
  final int sizeBytes;
  final String? sha256Url;
}

/// Interpreta o JSON de `releases/latest`. `null` se o release não serve:
/// rascunho, pré-lançamento, tag que não é `vX.Y.Z` ou sem asset `.apk`.
/// Lança [UpdateCheckException] se o JSON não for um objeto válido.
LatestRelease? parseLatestRelease(String body) {
  final Object? json;
  try {
    json = jsonDecode(body);
  } on FormatException catch (e) {
    throw UpdateCheckException(UpdateCheckFailure.invalidResponse, '$e');
  }
  if (json is! Map<String, Object?>) {
    throw const UpdateCheckException(UpdateCheckFailure.invalidResponse);
  }
  if (json['draft'] == true || json['prerelease'] == true) return null;
  final tag = json['tag_name'];
  if (tag is! String) return null;
  final version = AppVersion.tryParse(tag);
  if (version == null) return null;
  final assets = json['assets'];
  if (assets is! List<Object?>) return null;
  Map<String, Object?>? apk;
  String? shaUrl;
  for (final asset in assets) {
    if (asset is! Map<String, Object?>) continue;
    final name = asset['name'];
    final url = asset['browser_download_url'];
    if (name is! String || url is! String) continue;
    if (name.endsWith('.apk')) {
      apk ??= asset;
    } else if (name.endsWith('.apk.sha256')) {
      shaUrl ??= url;
    }
  }
  if (apk == null) return null;
  final size = apk['size'];
  return LatestRelease(
    version: version,
    apkUrl: apk['browser_download_url']! as String,
    sizeBytes: size is int ? size : 0,
    sha256Url: shaUrl,
  );
}

/// Primeiro hash SHA-256 (64 dígitos hexadecimais) do texto de um `.sha256`;
/// `null` se não houver. Aceita o formato `hash  arquivo` do `shasum`.
String? parseSha256(String text) {
  final match = RegExp(r'\b[0-9a-fA-F]{64}\b').firstMatch(text);
  return match?.group(0)?.toLowerCase();
}
