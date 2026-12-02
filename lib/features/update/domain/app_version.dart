import 'package:meta/meta.dart';

/// Versão `MAJOR.MINOR.PATCH` do app (o `versionName` do `pubspec.yaml`).
/// Dart puro: a comparação decide se há atualização (RNF-07).
@immutable
class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.major, this.minor, this.patch);

  /// Aceita `1.2.3` e `v1.2.3`. Qualquer outra forma (`1.2`, `1.2.3-beta`,
  /// `1.2.3+4`) lança [FormatException].
  factory AppVersion.parse(String text) {
    final match = _pattern.firstMatch(text.trim());
    if (match == null) {
      throw FormatException('Versão inválida', text);
    }
    return AppVersion(
      int.parse(match.group(1)!),
      int.parse(match.group(2)!),
      int.parse(match.group(3)!),
    );
  }

  /// Como [AppVersion.parse], mas `null` se inválida.
  static AppVersion? tryParse(String text) {
    try {
      return AppVersion.parse(text);
    } on FormatException {
      return null;
    }
  }

  static final _pattern = RegExp(r'^v?(\d{1,6})\.(\d{1,6})\.(\d{1,6})$');

  final int major;
  final int minor;
  final int patch;

  @override
  int compareTo(AppVersion other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    return patch.compareTo(other.patch);
  }

  bool operator >(AppVersion other) => compareTo(other) > 0;

  @override
  bool operator ==(Object other) =>
      other is AppVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch);

  @override
  String toString() => '$major.$minor.$patch';
}
