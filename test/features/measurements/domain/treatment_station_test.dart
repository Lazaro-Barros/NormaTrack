import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_period.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';

void main() {
  final at = DateTime.utc(2026, 11, 26, 12);
  final workdays = Weekdays([1, 2, 3, 4, 5]);

  TreatmentStation station({
    MeasurementContext context = MeasurementContext.water,
    MeasurementFrequency frequency = MeasurementFrequency.daily,
    List<StationSchedule> schedules = const [],
  }) => TreatmentStation(
    id: 's1',
    companyId: 'c1',
    context: context,
    name: 'SAAE de Jucás',
    frequency: frequency,
    schedules: schedules,
    createdAt: at,
    updatedAt: at,
  );

  // 16/11/2026 é segunda; 26/11 é quinta. Fora de ordem de propósito.
  final eta = station(
    schedules: [
      StationSchedule(startDate: DateTime(2026, 11, 26), weekdays: workdays),
      StationSchedule(
        startDate: DateTime(2026, 11, 16),
        weekdays: Weekdays.all,
      ),
    ],
  );

  test('vigências ficam em ordem e a atual é a mais nova', () {
    expect(eta.schedules.map((s) => s.startDate.day), [16, 26]);
    expect(eta.weekdays, workdays);
    expect(eta.toInput().weekdays, workdays);
    expect(() => eta.schedules.clear(), throwsUnsupportedError);
    expect(station().weekdays, Weekdays.none);
  });

  test('os dias de uma data são os que valiam nela', () {
    expect(eta.weekdaysOn(DateTime(2026, 11, 15)), Weekdays.none);
    expect(eta.weekdaysOn(DateTime(2026, 11, 16)), Weekdays.all);
    expect(eta.weekdaysOn(DateTime(2026, 11, 25, 23, 59)), Weekdays.all);
    expect(eta.weekdaysOn(DateTime(2026, 11, 26)), workdays);
    expect(eta.weekdaysOn(DateTime(2027, 1, 1)), workdays);
  });

  test('a diária cobra só nos dias que valiam', () {
    bool charges(int day) => eta.chargesOn(
      MeasurementPeriod.containing(
        MeasurementFrequency.daily,
        DateTime(2026, 11, day),
      ),
    );
    expect(charges(15), isFalse, reason: 'antes da primeira vigência');
    expect(charges(22), isTrue, reason: 'domingo, quando valiam todos');
    expect(charges(27), isTrue, reason: 'sexta');
    expect(charges(28), isFalse, reason: 'sábado, já de segunda a sexta');
  });

  test('semanal, quinzenal e mensal cobram sempre', () {
    for (final f in MeasurementContext.effluent.frequencies) {
      final ete = station(context: MeasurementContext.effluent, frequency: f);
      expect(
        ete.chargesOn(MeasurementPeriod.containing(f, DateTime(2026, 11, 28))),
        isTrue,
      );
    }
  });

  test('igualdade considera as vigências', () {
    final same = station(schedules: eta.schedules);
    expect(same, eta);
    expect(same.hashCode, eta.hashCode);
    expect(station(schedules: [eta.schedules.first]), isNot(eta));
  });
}
