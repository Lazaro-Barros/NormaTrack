import '../../companies/domain/module_type.dart';
import 'measurement_frequency.dart';

/// Onde a medição acontece (RF-AMB-02/07).
///
/// A ordem é a de exibição. `code` é persistido e nunca muda (D007).
enum MeasurementContext {
  noise('noise', 'Ruídos', ModuleType.environmental, 'dB(A)'),
  waste('waste', 'Resíduos', ModuleType.environmental, 'kg'),
  effluent('effluent', 'Controle da ETE', ModuleType.environmental, null),
  water('water', 'Controle da ETA', ModuleType.environmental, null);

  const MeasurementContext(
    this.code,
    this.label,
    this.module,
    this.defaultUnit,
  );

  final String code;
  final String label;

  /// Módulo que precisa estar habilitado na empresa.
  final ModuleType module;

  /// Unidade sugerida para parâmetros novos.
  final String? defaultUnit;

  /// Se os parâmetros pertencem a uma estação de tratamento.
  bool get usesStation => stationLabel != null;

  /// Nome curto do tipo de estação; `null` fora de ETE e ETA.
  String? get stationLabel => switch (this) {
    effluent => 'ETE',
    water => 'ETA',
    noise || waste => null,
  };

  /// Casas decimais do valor lançado (C30: estações até duas).
  int get valueDecimals => usesStation ? 2 : 1;

  /// Frequências aceitas nos parâmetros (e nas estações) do contexto (C8).
  List<MeasurementFrequency> get frequencies => switch (this) {
    noise => const [MeasurementFrequency.weekly],
    waste => const [MeasurementFrequency.weekly, MeasurementFrequency.monthly],
    effluent => const [
      MeasurementFrequency.weekly,
      MeasurementFrequency.biweekly,
      MeasurementFrequency.monthly,
    ],
    water => const [MeasurementFrequency.daily],
  };

  static MeasurementContext fromCode(String code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => throw ArgumentError.value(code, 'code', 'MeasurementContext'),
  );
}
