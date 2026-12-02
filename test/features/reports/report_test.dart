import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/core/database/app_database.dart';
import 'package:normatrack/features/companies/data/local_company_repository.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/data/local_measurement_repository.dart';
import 'package:normatrack/features/measurements/data/local_treatment_station_repository.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_parameter.dart';
import 'package:normatrack/features/measurements/domain/measurement_period.dart';
import 'package:normatrack/features/measurements/domain/treatment_station.dart';
import 'package:normatrack/features/measurements/domain/waste_class.dart';
import 'package:normatrack/features/measurements/domain/weekdays.dart';
import 'package:normatrack/features/reports/data/xlsx_report.dart';
import 'package:normatrack/features/reports/domain/load_report.dart';
import 'package:normatrack/features/reports/domain/report.dart';

void main() {
  final from = DateTime(2026, 12, 1);
  final to = DateTime(2026, 12, 31);
  const noise = MeasurementContext.noise;
  const waste = MeasurementContext.waste;
  const effluent = MeasurementContext.effluent;
  const water = MeasurementContext.water;
  const weekly = MeasurementFrequency.weekly;

  late AppDatabase db;
  late LocalCompanyRepository companies;
  late LocalMeasurementRepository measurements;
  late LocalTreatmentStationRepository stations;
  late LoadReport load;
  late Company company;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    var id = 0;
    String newId() => 'row-${++id}';
    DateTime clock() => DateTime.utc(2026, 12, 31, 12);
    companies = LocalCompanyRepository(db, clock: clock, newId: newId);
    measurements = LocalMeasurementRepository(db, clock: clock, newId: newId);
    stations = LocalTreatmentStationRepository(db, clock: clock, newId: newId);
    load = LoadReport(companies, measurements, stations);
    company = await companies.create(
      const CompanyInput(
        legalName: 'Indústria São José',
        cnpj: '11222333000181',
        enabledModules: {ModuleType.environmental},
      ),
    );
  });
  tearDown(() => db.close());

  Future<MeasurementParameter> point(String label, {String? companyId}) =>
      measurements.createParameter(
        companyId ?? company.id,
        noise,
        MeasurementParameterInput(
          name: label,
          unit: 'dB(A)',
          frequency: weekly,
          startDate: DateTime(2026, 11, 1),
        ),
      );

  Future<void> save(
    MeasurementParameter p,
    DateTime date,
    MeasurementEntry? entry,
  ) => measurements.savePeriod(
    MeasurementPeriod.containing(p.frequency, date),
    {p.id: entry},
    today: to,
  );

  ReportRequest request(Set<MeasurementContext> contexts, {DateTime? end}) =>
      ReportRequest(
        companyId: company.id,
        from: from,
        to: end ?? to,
        contexts: contexts,
      );

  test(
    'mantém somente períodos inteiros, inclui arquivados e exclui apagados',
    () async {
      final archived = await point('Portão');
      await save(archived, from, const MeasurementEntry(value: 80));
      await save(
        archived,
        DateTime(2026, 12, 7),
        const MeasurementEntry(value: 0),
      );
      await save(
        archived,
        DateTime(2026, 12, 14),
        const MeasurementEntry(note: '=Sem acesso à estação'),
      );
      await save(archived, to, const MeasurementEntry(value: 90));
      await measurements.archiveParameter(archived.id);

      final erasedEntry = await point('Apagou só a medição');
      await save(
        erasedEntry,
        DateTime(2026, 12, 7),
        const MeasurementEntry(value: 11),
      );
      await save(erasedEntry, DateTime(2026, 12, 7), null);

      final erasedPoint = await point('Ponto apagado');
      await save(
        erasedPoint,
        DateTime(2026, 12, 7),
        const MeasurementEntry(value: 22),
      );
      await measurements.deleteParameter(erasedPoint.id);

      final other = await companies.create(
        const CompanyInput(
          legalName: 'Outra empresa',
          enabledModules: {ModuleType.environmental},
        ),
      );
      final otherPoint = await point('Portão', companyId: other.id);
      await save(
        otherPoint,
        DateTime(2026, 12, 7),
        const MeasurementEntry(value: 55),
      );

      final report = await load(request({noise}));
      expect(report.rows.keys, [noise]);
      final rows = report.rows[noise]!;
      expect(rows.map((row) => row.parameter.id), [archived.id, archived.id]);
      expect(rows.map((row) => row.period.start), [
        DateTime(2026, 12, 7),
        DateTime(2026, 12, 14),
      ]);
      expect(rows.first.measurement.value, 0);
      expect(rows.last.measurement.isSkipped, isTrue);
      expect(rows.last.measurement.note, '=Sem acesso à estação');

      final book = Excel.decodeBytes(encodeXlsxReport(report));
      expect(book.tables.keys, ['Relatório', 'Ruídos']);
      expect(
        book['Relatório'].rows[2][1]?.value,
        TextCellValue('11.222.333/0001-81'),
      );
      final data = book['Ruídos'].rows;
      expect(data[1][0]?.value, DateCellValue(year: 2026, month: 12, day: 7));
      expect(data[1][1]?.value, DateCellValue(year: 2026, month: 12, day: 13));
      expect(data[1][5]?.value, anyOf(IntCellValue(0), DoubleCellValue(0)));
      expect(data[2][5]?.value, isNull);
      expect(data[2][6]?.value, TextCellValue('Sem medição'));
      expect(data[2][7]?.value, TextCellValue('=Sem acesso à estação'));
    },
  );

  test('resíduos mantêm o total informado, ETE respeita quinzena e ETA inclui o dia final', () async {
    final material = await measurements.createParameter(
      company.id,
      waste,
      MeasurementParameterInput(
        name: 'Óleo',
        unit: 'kg',
        frequency: MeasurementFrequency.monthly,
        startDate: from,
        wasteClass: WasteClass.classI,
      ),
    );
    await save(material, from, const MeasurementEntry(value: 30, stored: 110));

    for (final (context, frequency, date, name) in [
      (effluent, MeasurementFrequency.biweekly, from, 'Estação de efluentes'),
      (water, MeasurementFrequency.daily, to, 'Estação de água'),
    ]) {
      final station = await stations.createStation(
        company.id,
        context,
        TreatmentStationInput(
          name: name,
          frequency: frequency,
          weekdays: context == water ? Weekdays.all : Weekdays.none,
        ),
        today: from,
      );
      final parameters = await measurements
          .watchParameters(company.id, context)
          .first;
      await save(parameters.first, date, const MeasurementEntry(value: 7.25));
      await stations.archiveStation(station.id);
    }

    final report = await load(request({noise, waste, effluent, water}));
    expect(report.rows[effluent]!.single.period.end, DateTime(2026, 12, 15));
    expect(report.rows[water]!.single.period.end, to);
    expect(report.rows[water]!.single.station!.name, 'Estação de água');
    final book = Excel.decodeBytes(encodeXlsxReport(report));
    expect(book.tables.keys, ['Relatório', 'Ruídos', 'Resíduos', 'ETE', 'ETA']);
    expect(
      book['Ruídos'].rows[1][0]?.value,
      TextCellValue('Sem lançamentos no período'),
    );
    final materialRow = book['Resíduos'].rows[1];
    expect(materialRow[3]?.value, TextCellValue('Classe I'));
    expect(materialRow[5]?.value, anyOf(IntCellValue(30), DoubleCellValue(30)));
    expect(
      materialRow[6]?.value,
      anyOf(IntCellValue(110), DoubleCellValue(110)),
    );
    final treatmentRow = book['ETA'].rows[1];
    expect(treatmentRow[3]?.value, TextCellValue('Estação de água'));
    expect(treatmentRow[6]?.value, DoubleCellValue(7.25));

    final partial = await load(
      request({waste, effluent}, end: DateTime(2026, 12, 14)),
    );
    expect(partial.isEmpty, isTrue);
    final fortnight = await load(
      request({effluent}, end: DateTime(2026, 12, 15)),
    );
    expect(fortnight.rows[effluent], hasLength(1));
  });

  test('valida as datas, a seleção e o módulo Ambiental', () async {
    final withoutModule = await companies.create(
      const CompanyInput(legalName: 'Sem módulo'),
    );
    await expectLater(load(request({})), throwsA(ReportLoadError.noContents));
    await expectLater(
      load(request({water}, end: DateTime(2026, 11, 30))),
      throwsA(ReportLoadError.invalidInterval),
    );
    await expectLater(
      load(
        ReportRequest(
          companyId: withoutModule.id,
          from: from,
          to: to,
          contexts: {water},
        ),
      ),
      throwsA(ReportLoadError.companyUnavailable),
    );
  });
}
