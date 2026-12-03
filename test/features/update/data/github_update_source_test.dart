import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/update/data/github_update_source.dart';
import 'package:normatrack/features/update/data/ota_update_installer.dart';
import 'package:normatrack/features/update/domain/update.dart';
import 'package:ota_update/ota_update.dart';

const sha = '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';

String manifest({
  Object? version = '1.0.6',
  Object? apk = 'NormaTrack-1.0.6.apk',
  Object? size = 25690112,
  Object? sha256 = sha,
}) => jsonEncode({
  'version': ?version,
  'apk': ?apk,
  'size': ?size,
  'sha256': ?sha256,
});

Uri dir(String tag) =>
    Uri.parse('https://github.com/o/r/releases/download/$tag/');

void main() {
  group('parseUpdateManifest', () {
    test('manifesto completo', () {
      final info = parseUpdateManifest(manifest(), downloadDir: dir)!;
      expect(info.version.toString(), '1.0.6');
      expect(
        info.apkUrl,
        'https://github.com/o/r/releases/download/v1.0.6/NormaTrack-1.0.6.apk',
      );
      expect(info.sizeBytes, 25690112);
      expect(info.sha256, sha);
    });

    test(
      'hash em maiúsculas é normalizado; hash inválido ou ausente é null',
      () {
        expect(
          parseUpdateManifest(
            manifest(sha256: sha.toUpperCase()),
            downloadDir: dir,
          )!.sha256,
          sha,
        );
        expect(
          parseUpdateManifest(
            manifest(sha256: 'abc'),
            downloadDir: dir,
          )!.sha256,
          isNull,
        );
        expect(
          parseUpdateManifest(manifest(sha256: null), downloadDir: dir)!.sha256,
          isNull,
        );
      },
    );

    test('sem tamanho vira 0', () {
      expect(
        parseUpdateManifest(manifest(size: null), downloadDir: dir)!.sizeBytes,
        0,
      );
    });

    test('versão inválida ou APK ausente/estranho são ignorados', () {
      for (final body in [
        manifest(version: 'nightly'),
        manifest(version: '1.0'),
        manifest(version: null),
        manifest(apk: null),
        manifest(apk: '../x.apk'),
        manifest(apk: 'NormaTrack.zip'),
      ]) {
        expect(
          parseUpdateManifest(body, downloadDir: dir),
          isNull,
          reason: body,
        );
      }
    });

    test('JSON quebrado ou de outro formato é resposta inválida', () {
      for (final body in ['{', '[]', '"x"']) {
        expect(
          () => parseUpdateManifest(body, downloadDir: dir),
          throwsA(
            isA<UpdateCheckException>().having(
              (e) => e.failure,
              'failure',
              UpdateCheckFailure.invalidResponse,
            ),
          ),
          reason: body,
        );
      }
    });
  });

  group('mapOtaEvent', () {
    test('download com porcentagem', () {
      final p = mapOtaEvent(OtaStatus.DOWNLOADING, '42')!;
      expect(p.phase, InstallPhase.downloading);
      expect(p.percent, 42);
    });

    test('porcentagem inválida ou fora da faixa', () {
      expect(mapOtaEvent(OtaStatus.DOWNLOADING, null)!.percent, 0);
      expect(mapOtaEvent(OtaStatus.DOWNLOADING, '250')!.percent, 100);
    });

    test('instalando, cancelado e permissão', () {
      expect(
        mapOtaEvent(OtaStatus.INSTALLING, null)!.phase,
        InstallPhase.installing,
      );
      expect(
        mapOtaEvent(OtaStatus.CANCELED, null)!.phase,
        InstallPhase.canceled,
      );
      expect(
        mapOtaEvent(OtaStatus.PERMISSION_NOT_GRANTED_ERROR, 'x')!.phase,
        InstallPhase.permissionDenied,
      );
    });

    test('erros viram falha com a mensagem', () {
      for (final s in [
        OtaStatus.DOWNLOAD_ERROR,
        OtaStatus.CHECKSUM_ERROR,
        OtaStatus.INTERNAL_ERROR,
        OtaStatus.INSTALLATION_ERROR,
        OtaStatus.ALREADY_RUNNING_ERROR,
      ]) {
        final p = mapOtaEvent(s, 'ruim')!;
        expect(p.phase, InstallPhase.failed, reason: '$s');
        expect(p.message, 'ruim');
      }
    });
  });

  group('GithubUpdateSource com servidor local', () {
    late HttpServer server;
    late int Function(String path) statusFor;
    late String Function(String path) bodyFor;
    late String? Function(String path) locationFor;
    final requested = <String>[];
    late bool hang;

    setUp(() async {
      requested.clear();
      hang = false;
      statusFor = (_) => 200;
      bodyFor = (_) => '';
      locationFor = (_) => null;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        requested.add(request.uri.path);
        if (hang) return;
        request.response.statusCode = statusFor(request.uri.path);
        final location = locationFor(request.uri.path);
        if (location != null) {
          request.response.headers.set(HttpHeaders.locationHeader, location);
        }
        request.response.write(bodyFor(request.uri.path));
        await request.response.close();
      });
    });

    tearDown(() => server.close(force: true));

    GithubUpdateSource source({Duration? timeout}) => GithubUpdateSource(
      repository: 'o/r',
      base: Uri.parse('http://127.0.0.1:${server.port}'),
      timeout: timeout ?? const Duration(seconds: 5),
    );

    test('segue o redirecionamento do latest até o update.json', () async {
      statusFor = (path) => path.contains('/latest/') ? 302 : 200;
      locationFor = (path) => '/o/r/releases/download/v1.0.6/update.json';
      bodyFor = (path) => path.contains('/latest/') ? '' : manifest();
      final info = await source().latest();
      expect(requested, [
        '/o/r/releases/latest/download/update.json',
        '/o/r/releases/download/v1.0.6/update.json',
      ]);
      expect(info!.version.toString(), '1.0.6');
      expect(info.sha256, sha);
      expect(
        info.apkUrl,
        'http://127.0.0.1:${server.port}'
        '/o/r/releases/download/v1.0.6/NormaTrack-1.0.6.apk',
      );
    });

    test('404 é "ainda não há release com update.json"', () async {
      statusFor = (_) => 404;
      expect(await source().latest(), isNull);
    });

    test('403 e 429 são limite de consultas', () async {
      for (final code in [403, 429]) {
        statusFor = (_) => code;
        await expectLater(
          source().latest(),
          throwsA(
            isA<UpdateCheckException>().having(
              (e) => e.failure,
              'failure',
              UpdateCheckFailure.rateLimited,
            ),
          ),
        );
      }
    });

    test('500 é resposta inválida', () async {
      statusFor = (_) => 500;
      await expectLater(
        source().latest(),
        throwsA(
          isA<UpdateCheckException>().having(
            (e) => e.failure,
            'failure',
            UpdateCheckFailure.invalidResponse,
          ),
        ),
      );
    });

    test('servidor que não responde estoura o tempo (rede)', () async {
      hang = true;
      await expectLater(
        source(timeout: const Duration(milliseconds: 200)).latest(),
        throwsA(
          isA<UpdateCheckException>().having(
            (e) => e.failure,
            'failure',
            UpdateCheckFailure.network,
          ),
        ),
      );
    });

    test('sem servidor é erro de rede', () async {
      final unreachable = source();
      await server.close(force: true);
      await expectLater(
        unreachable.latest(),
        throwsA(
          isA<UpdateCheckException>().having(
            (e) => e.failure,
            'failure',
            UpdateCheckFailure.network,
          ),
        ),
      );
    });
  });
}
