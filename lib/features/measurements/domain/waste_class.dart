/// Classe do resíduo pela ABNT NBR 10004 (RF-AMB-03/04, C7). "Resíduos
/// perigosos" são a Classe I.
///
/// A ordem é a de exibição. `code` é persistido e nunca muda (D007).
enum WasteClass {
  classI('class_i', 'Classe I', 'Perigosos'),
  classIIA('class_ii_a', 'Classe II-A', 'Não perigosos, não inertes'),
  classIIB('class_ii_b', 'Classe II-B', 'Não perigosos, inertes');

  const WasteClass(this.code, this.label, this.description);

  final String code;
  final String label;
  final String description;

  static WasteClass fromCode(String code) => values.firstWhere(
    (v) => v.code == code,
    orElse: () => throw ArgumentError.value(code, 'code', 'WasteClass'),
  );
}
