import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/update/domain/app_version.dart';
import 'package:normatrack/features/update/domain/update.dart';

class _Source implements UpdateSource {
  _Source({this.info, this.failure});

  final UpdateInfo? info;
  final UpdateCheckFailure? failure;

  @override
  Future<UpdateInfo?> latest() async {
    if (failure case final f?) throw UpdateCheckException(f);
    return info;
  }
}

UpdateInfo release(String version) => UpdateInfo(
  version: AppVersion.parse(version),
  apkUrl: 'https://example.com/$version.apk',
  sizeBytes: 1000,
);

void main() {
  final installed = AppVersion.parse('1.0.0');

  group('checkForUpdate', () {
    test('release mais novo é oferecido', () async {
      final info = release('1.0.1');
      final result = await checkForUpdate(_Source(info: info), installed);
      expect(result, isA<UpdateAvailable>());
      expect((result as UpdateAvailable).info, info);
    });

    test('release igual ou mais antigo não é oferecido', () async {
      for (final v in ['1.0.0', '0.9.9']) {
        final result = await checkForUpdate(
          _Source(info: release(v)),
          installed,
        );
        expect(result, isA<UpToDate>(), reason: v);
      }
    });

    test('sem release', () async {
      expect(await checkForUpdate(_Source(), installed), isA<UpToDate>());
    });

    test('falha vira resultado, não exceção', () async {
      final result = await checkForUpdate(
        _Source(failure: UpdateCheckFailure.network),
        installed,
      );
      expect(result, isA<UpdateCheckFailed>());
      expect((result as UpdateCheckFailed).failure, UpdateCheckFailure.network);
    });
  });

  group('shouldAutoCheck', () {
    final now = DateTime.utc(2026, 12, 2, 12);

    test('nunca checou', () => expect(shouldAutoCheck(null, now), isTrue));

    test('menos de 24 horas depois não checa', () {
      expect(
        shouldAutoCheck(now.subtract(const Duration(hours: 23)), now),
        isFalse,
      );
    });

    test('24 horas depois checa', () {
      expect(
        shouldAutoCheck(now.subtract(const Duration(hours: 24)), now),
        isTrue,
      );
    });
  });
}
