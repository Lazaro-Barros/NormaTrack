import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';

void main() {
  void checkCodes<T extends Enum>(
    List<T> values,
    String Function(T) code,
    T Function(String) fromCode,
  ) {
    for (final v in values) {
      expect(fromCode(code(v)), v);
    }
    expect(values.map(code).toSet(), hasLength(values.length));
    expect(() => fromCode('desconhecido'), throwsArgumentError);
  }

  test('MeasurementContext', () {
    checkCodes(
      MeasurementContext.values,
      (v) => v.code,
      MeasurementContext.fromCode,
    );
    expect(MeasurementContext.values.map((v) => v.code), [
      'noise',
      'waste',
      'effluent',
      'water',
    ]);
    expect(MeasurementContext.noise.defaultUnit, 'dB(A)');
    expect(MeasurementContext.waste.defaultUnit, 'kg');
    expect(MeasurementContext.waste.label, 'Resíduos');
    expect(MeasurementContext.noise.frequencies, [MeasurementFrequency.weekly]);
    expect(MeasurementContext.waste.frequencies, [
      MeasurementFrequency.weekly,
      MeasurementFrequency.monthly,
    ]);
    expect(MeasurementContext.effluent.frequencies, [
      MeasurementFrequency.weekly,
      MeasurementFrequency.biweekly,
      MeasurementFrequency.monthly,
    ]);
    expect(MeasurementContext.water.frequencies, [MeasurementFrequency.daily]);
    expect(MeasurementContext.values.map((v) => v.stationLabel), [
      null,
      null,
      'ETE',
      'ETA',
    ]);
    expect(MeasurementContext.values.where((v) => v.usesStation), [
      MeasurementContext.effluent,
      MeasurementContext.water,
    ]);
    expect(MeasurementContext.values.map((v) => v.module).toSet(), {
      ModuleType.environmental,
    });
  });

  test('MeasurementFrequency', () {
    checkCodes(
      MeasurementFrequency.values,
      (v) => v.code,
      MeasurementFrequency.fromCode,
    );
    expect(MeasurementFrequency.values.map((v) => v.code), [
      'daily',
      'weekly',
      'biweekly',
      'monthly',
    ]);
    expect(MeasurementFrequency.biweekly.label, 'Quinzenal');
  });

  test('WasteClass', () {
    checkCodes(WasteClass.values, (v) => v.code, WasteClass.fromCode);
    expect(WasteClass.values.map((v) => v.code), [
      'class_i',
      'class_ii_a',
      'class_ii_b',
    ]);
    expect(WasteClass.values.map((v) => v.label), [
      'Classe I',
      'Classe II-A',
      'Classe II-B',
    ]);
    expect(WasteClass.classI.description, 'Perigosos');
  });
}
