import '../../companies/domain/authority.dart';

const controlledProductAuthorities = [Authority.federalPolice, Authority.army];

enum ControlledProductFailure { unavailable, invalid, locked }

class ControlledProductException implements Exception {
  const ControlledProductException(this.failure);

  final ControlledProductFailure failure;
}

class ControlledProductInput {
  const ControlledProductInput({
    required this.name,
    required this.unit,
    required this.authority,
  });

  final String name;
  final String unit;
  final Authority authority;

  ControlledProductInput normalized() {
    // TODO(RF-PCT-02): confirmar unidade livre e nomes repetidos (C34).
    final name = this.name.trim();
    final unit = this.unit.trim();
    if (name.isEmpty ||
        unit.isEmpty ||
        !controlledProductAuthorities.contains(authority)) {
      throw const ControlledProductException(ControlledProductFailure.invalid);
    }
    return ControlledProductInput(name: name, unit: unit, authority: authority);
  }
}

class ControlledProduct {
  const ControlledProduct({
    required this.id,
    required this.companyId,
    required this.name,
    required this.unit,
    required this.authority,
    required this.archivedAt,
  });

  final String id;
  final String companyId;
  final String name;
  final String unit;
  final Authority authority;
  final DateTime? archivedAt;

  bool get isArchived => archivedAt != null;
}
