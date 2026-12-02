import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/update/data/github_update_source.dart';
import 'package:normatrack/features/update/data/ota_update_installer.dart';
import 'package:normatrack/features/update/domain/update.dart';
import 'package:ota_update/ota_update.dart';

const sha = '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';

String releaseJson({
  String tag = 'v1.0.1',
  bool draft = false,
  bool prerelease = false,
  List<Map<String, Object?>>? assets,
}) => jsonEncode({
  'tag_name': tag,
  'draft': draft,
  'prerelease': prerelease,
  'assets':
      assets ??
      [
        {
          'name': 'NormaTrack-1.0.1.apk',
          'browser_download_url': 'https://example.com/NormaTrack-1.0.1.apk',
          'size': 24762368,
        },
        {
          'name': 'NormaTrack-1.0.1.apk.sha256',
          'browser_download_url': 'https://example.com/NormaTrack-1.0.1.sha',
          'size': 65,
        },
      ],
});

void main() {
  group('parseLatestRelease', () {
    test('release completo', () {
      final r = parseLatestRelease(releaseJson())!;
      expect(r.version.toString(), '1.0.1');
      expect(r.apkUrl, 'https://example.com/NormaTrack-1.0.1.apk');
      expect(r.sizeBytes, 24762368);
      expect(r.sha256Url, 'https://example.com/NormaTrack-1.0.1.sha');
    });

    test('sem .sha256 continua válido', () {
      final r = parseLatestRelease(
        releaseJson(
          assets: [
            {
              'name': 'app.apk',
              'browser_download_url': 'https://example.com/app.apk',
              'size': 5,
            },
          ],
        ),
      )!;
      expect(r.sha256Url, isNull);
    });

    test('rascunho, pré-lançamento, tag inválida e sem apk são ignorados', () {
      expect(parseLatestRelease(releaseJson(draft: true)), isNull);
      expect(parseLatestRelease(releaseJson(prerelease: true)), isNull);
      expect(parseLatestRelease(releaseJson(tag: 'nightly')), isNull);
      expect(parseLatestRelease(releaseJson(tag: 'v1.0')), isNull);
      expect(parseLatestRelease(releaseJson(assets: [])), isNull);
    });

    test('JSON quebrado ou de outro formato é resposta inválida', () {
      for (final body in ['{', '[]', '"x"']) {
        expect(
          () => parseLatestRelease(body),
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

  group('parseSha256', () {
    test('só o hash ou no formato do shasum', () {
      expect(parseSha256('$sha\n'), sha);
      expect(parseSha256('${sha.toUpperCase()}  NormaTrack-1.0.1.apk'), sha);
    });

    test('sem hash', () {
      expect(parseSha256(''), isNull);
      expect(parseSha256('abc'), isNull);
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
    final requested = <String>[];
    late bool hang;

    setUp(() async {
      requested.clear();
      hang = false;
      statusFor = (_) => 200;
      bodyFor = (_) => '';
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        requested.add(request.uri.path);
        if (hang) return;
        request.response.statusCode = statusFor(request.uri.path);
        request.response.write(bodyFor(request.uri.path));
        await request.response.close();
      });
    });

    tearDown(() => server.close(force: true));

    GithubUpdateSource source({Duration? timeout}) => GithubUpdateSource(
      repository: 'o/r',
      apiBase: Uri.parse('http://127.0.0.1:${server.port}'),
      timeout: timeout ?? const Duration(seconds: 5),
    );

    String assets() => releaseJson(
      assets: [
        {
          'name': 'a.apk',
          'browser_download_url':
              'http://127.0.0.1:${server.port}/download/a.apk',
          'size': 10,
        },
        {
          'name': 'a.apk.sha256',
          'browser_download_url':
              'http://127.0.0.1:${server.port}/download/a.sha',
          'size': 65,
        },
      ],
    );

    test('release válido com hash', () async {
      bodyFor = (path) => path.endsWith('.sha') ? '$sha  a.apk\n' : assets();
      final info = await source().latest();
      expect(info!.version.toString(), '1.0.1');
      expect(info.sizeBytes, 10);
      expect(info.sha256, sha);
      expect(requested.first, '/repos/o/r/releases/latest');
    });

    test('.sha256 que falha não impede a atualização', () async {
      bodyFor = (path) => assets();
      statusFor = (path) => path.endsWith('.sha') ? 500 : 200;
      final info = await source().latest();
      expect(info, isNotNull);
      expect(info!.sha256, isNull);
    });

    test('404 é "ainda não há release"', () async {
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
