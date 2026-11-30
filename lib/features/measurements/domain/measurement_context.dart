import '../../companies/domain/module_type.dart';
import 'measurement_frequency.dart';

/// Onde a medição acontece (RF-AMB-02/07).
///
/// A ordem é a de exibição. `code` é persistido e nunca muda (D007).
enum MeasurementContext {
  noise('noise', 'Ruídos', ModuleType.environmental, 'dB(A)'),
  waste('waste', 'Resíduos', ModuleType.environmental, 'kg'),
  // TODO(RF-AMB-07): várias estações por empresa entram na task 017 (C8).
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

  /// Frequências aceitas nos parâmetros do contexto.
  // TODO(RF-AMB-07): restringir ETE e ETA na task 017 (C8).
  List<MeasurementFrequency> get frequencies => switch (this) {
    noise => const [MeasurementFrequency.weekly],
    waste => const [MeasurementFrequency.weekly, MeasurementFrequency.monthly],
    effluent || water => MeasurementFrequency.values,
  };

  static MeasurementContext fromCode(String code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => throw ArgumentError.value(code, 'code', 'MeasurementContext'),
  );
}
