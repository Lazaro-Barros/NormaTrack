import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/measurement_period.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';
import 'package:normatrack/features/measurements/presentation/station_labels.dart';

void main() {
  final at = DateTime.utc(2026, 9, 29);

  TreatmentStation station({
    MeasurementContext context = MeasurementContext.effluent,
    MeasurementFrequency frequency = MeasurementFrequency.biweekly,
    Weekdays? weekdays,
    bool archived = false,
  }) => TreatmentStation(
    id: 's1',
    companyId: 'c1',
    context: context,
    name: 'Estação',
    frequency: frequency,
    schedules: [
      if (weekdays != null)
        StationSchedule(startDate: DateTime(2026, 9, 1), weekdays: weekdays),
    ],
    archivedAt: archived ? at : null,
    createdAt: at,
    updatedAt: at,
  );

  TreatmentStation eta(Weekdays weekdays, {bool archived = false}) => station(
    context: MeasurementContext.water,
    frequency: MeasurementFrequency.daily,
    weekdays: weekdays,
    archived: archived,
  );

  MeasurementParameter param({String? unit, double? min, double? max}) =>
      MeasurementParameter(
        id: 'p1',
        companyId: 'c1',
        context: MeasurementContext.effluent,
        name: 'pH',
        unit: unit,
        frequency: MeasurementFrequency.weekly,
        position: 0,
        startDate: at,
        limitMin: min,
        limitMax: max,
        createdAt: at,
        updatedAt: at,
      );

  test('dias da semana', () {
    expect(weekdaysLabel(Weekdays.all), 'Todos os dias');
    expect(weekdaysLabel(Weekdays([1, 2, 3, 4, 5])), 'Segunda a sexta');
    expect(weekdaysLabel(Weekdays([1, 2, 3, 4, 5, 6])), 'Segunda a sábado');
    expect(weekdaysLabel(Weekdays([5, 1, 3])), 'Seg, qua, sex');
    expect(weekdaysLabel(Weekdays([7])), 'Dom');
    expect(weekdaysLabel(Weekdays.none), '');
    expect(weekdayShortLabels.keys, [1, 2, 3, 4, 5, 6, 7]);
    expect(weekdayLongLabels.keys, weekdayShortLabels.keys);
  });

  test('contagens', () {
    expect(parameterCount(0), 'Nenhum parâmetro');
    expect(parameterCount(1), '1 parâmetro');
    expect(parameterCount(3), '3 parâmetros');
    expect(stationCount(1), '1 estação');
    expect(stationCount(2), '2 estações');
  });

  test('linhas e descrição da estação', () {
    expect(stationSubtitle(station(), 3), 'Quinzenal · 3 parâmetros');
    expect(
      stationSubtitle(eta(Weekdays([1, 2, 3, 4, 5])), 1),
      'Segunda a sexta · 1 parâmetro',
    );
    expect(
      archivedStationSubtitle(eta(Weekdays.all, archived: true)),
      'ETA · Todos os dias',
    );
    expect(archivedStationSubtitle(station()), 'ETE · Quinzenal');
    expect(stationDescription(station()), 'ETE · lançamento quinzenal');
    expect(
      stationDescription(eta(Weekdays([1, 3]), archived: true)),
      'ETA · lançamento diário, seg, qua · desativada',
    );
  });

  test('número com até duas casas e ao menos uma', () {
    expect(formatMeasure(6), '6,0');
    expect(formatMeasure(0.2), '0,2');
    expect(formatMeasure(0.25), '0,25');
    expect(formatMeasure(1500), '1500,0');
  });

  test('faixa do parâmetro', () {
    expect(stationParameterSubtitle(param(min: 6, max: 8)), 'Limite 6,0 a 8,0');
    expect(
      stationParameterSubtitle(param(unit: 'mg/L', min: 0.2)),
      'mg/L · limite mínimo 0,2',
    );
    expect(
      stationParameterSubtitle(param(unit: 'kg', max: 50)),
      'kg · limite máximo 50,0',
    );
    expect(stationParameterSubtitle(param(unit: 'kg')), 'kg · sem limite');
    expect(stationParameterSubtitle(param()), 'Sem limite');
  });

  test('stationRowSubtitle', () {
    expect(stationRowSubtitle(station(), 3), 'ETE · quinzenal · 3 parâmetros');
    expect(
      stationRowSubtitle(eta(Weekdays([1, 2, 3, 4])), 1),
      'ETA · seg, ter, qua, qui · 1 parâmetro',
    );
    expect(
      stationRowSubtitle(eta(Weekdays([1, 2, 3, 4, 5])), 0),
      'ETA · segunda a sexta · Nenhum parâmetro',
    );
  });

  test(
    'stationPeriodSubtitle: dia da semana na diária, intervalo nas demais',
    () {
      expect(
        stationPeriodSubtitle(
          MeasurementPeriod.containing(
            MeasurementFrequency.daily,
            DateTime(2026, 12, 2),
          ),
        ),
        'quarta-feira',
      );
      expect(
        stationPeriodSubtitle(
          MeasurementPeriod.containing(
            MeasurementFrequency.biweekly,
            DateTime(2026, 12, 2),
          ),
        ),
        '01 a 15/12/2026',
      );
    },
  );
}
