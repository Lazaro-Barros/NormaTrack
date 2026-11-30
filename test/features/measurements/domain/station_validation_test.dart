import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/station_defaults.dart';
import 'package:normatrack/features/measurements/domain/station_validation.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

void main() {
  TreatmentStationInput input({
    String name = 'ETE principal',
    MeasurementFrequency frequency = MeasurementFrequency.weekly,
    Weekdays weekdays = Weekdays.none,
  }) => TreatmentStationInput(
    name: name,
    frequency: frequency,
    weekdays: weekdays,
  );

  List<StationFieldError> errors(
    TreatmentStationInput i, [
    MeasurementContext context = MeasurementContext.effluent,
  ]) => validateStation(normalizeStationInput(i), context);

  test('normaliza os espaços do nome', () {
    expect(
      normalizeStationInput(input(name: '  SAAE   de Jucás ')).name,
      'SAAE de Jucás',
    );
  });

  test('ETE válida semanal, quinzenal e mensal', () {
    for (final f in MeasurementContext.effluent.frequencies) {
      expect(errors(input(frequency: f)), isEmpty);
    }
  });

  test('ETA válida é diária e tem dias', () {
    expect(
      errors(
        input(frequency: MeasurementFrequency.daily, weekdays: Weekdays.all),
        MeasurementContext.water,
      ),
      isEmpty,
    );
  });

  test('nome vazio', () {
    expect(errors(input(name: '  ')), [
      const StationFieldError(
        StationField.name,
        StationFieldErrorType.required,
      ),
    ]);
  });

  test('frequência de outro tipo', () {
    const invalid = StationFieldError(
      StationField.frequency,
      StationFieldErrorType.invalid,
    );
    expect(errors(input(frequency: MeasurementFrequency.daily)), [invalid]);
    expect(errors(input(weekdays: Weekdays.all), MeasurementContext.water), [
      invalid,
    ]);
  });

  test('ETA sem dias e ETE com dias', () {
    expect(
      errors(
        input(frequency: MeasurementFrequency.daily),
        MeasurementContext.water,
      ),
      [
        const StationFieldError(
          StationField.weekdays,
          StationFieldErrorType.required,
        ),
      ],
    );
    expect(errors(input(weekdays: Weekdays.all)), [
      const StationFieldError(
        StationField.weekdays,
        StationFieldErrorType.invalid,
      ),
    ]);
  });

  test('parâmetros padrão: pH 6 a 8 só na ETE', () {
    expect(
      stationDefaults(MeasurementContext.effluent)
          .map((d) => (d.name, d.unit, d.limitMin, d.limitMax)),
      [('pH', null, 6.0, 8.0), ('Vazão', 'm³/dia', null, null)],
    );
    expect(
      stationDefaults(MeasurementContext.water)
          .map((d) => (d.name, d.unit, d.limitMin, d.limitMax)),
      [
        ('pH', null, null, null),
        ('Cloro', 'mg/L', null, null),
        ('Turbidez', 'uNT', null, null),
      ],
    );
    expect(stationDefaults(MeasurementContext.noise), isEmpty);
    expect(stationDefaults(MeasurementContext.waste), isEmpty);
  });
}
