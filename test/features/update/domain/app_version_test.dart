import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/update/domain/app_version.dart';

void main() {
  group('parse', () {
    test('aceita com e sem o v', () {
      expect(AppVersion.parse('1.2.3'), const AppVersion(1, 2, 3));
      expect(AppVersion.parse('v1.2.3'), const AppVersion(1, 2, 3));
      expect(AppVersion.parse(' v10.0.21 '), const AppVersion(10, 0, 21));
    });

    test('recusa formas fora de X.Y.Z', () {
      for (final text in ['1.2', '1.2.3.4', 'a.b.c', '', 'v', '1.2.3-beta']) {
        expect(() => AppVersion.parse(text), throwsFormatException);
        expect(AppVersion.tryParse(text), isNull);
      }
      // O +N é o versionCode: não faz parte da versão comparada.
      expect(AppVersion.tryParse('1.2.3+4'), isNull);
    });
  });

  group('ordem', () {
    test('compara número a número, não texto', () {
      expect(AppVersion.parse('1.10.0') > AppVersion.parse('1.9.9'), isTrue);
      expect(AppVersion.parse('2.0.0') > AppVersion.parse('1.99.99'), isTrue);
      expect(AppVersion.parse('1.0.10') > AppVersion.parse('1.0.9'), isTrue);
    });

    test('igual não é maior', () {
      final a = AppVersion.parse('1.2.3');
      expect(a > AppVersion.parse('v1.2.3'), isFalse);
      expect(a == AppVersion.parse('v1.2.3'), isTrue);
      expect(a.hashCode, AppVersion.parse('1.2.3').hashCode);
    });

    test('mais antiga não é maior', () {
      expect(AppVersion.parse('1.0.0') > AppVersion.parse('1.0.1'), isFalse);
    });

    test('toString sem o v', () {
      expect(AppVersion.parse('v1.2.3').toString(), '1.2.3');
    });
  });
}
