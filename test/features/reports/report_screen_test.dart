import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/theme/app_theme.dart';
import 'package:normatrack/core/providers.dart';
import 'package:normatrack/features/companies/data/local_company_repository.dart';
import 'package:normatrack/features/companies/domain/company.dart';
import 'package:normatrack/features/companies/domain/module_type.dart';
import 'package:normatrack/features/measurements/domain/measurement.dart';
import 'package:normatrack/features/measurements/domain/measurement_context.dart';
import 'package:normatrack/features/measurements/domain/measurement_frequency.dart';
import 'package:normatrack/features/measurements/domain/measurement_period.dart';
import 'package:normatrack/features/reports/domain/load_report.dart';
import 'package:normatrack/features/reports/domain/report.dart';
import 'package:normatrack/features/reports/presentation/report_providers.dart';
import 'package:normatrack/features/reports/presentation/report_screen.dart';

import '../../helpers/fake_company_repository.dart';
import '../../helpers/fake_measurement_repository.dart';
import '../../helpers/pump_app.dart';

void main() {
  const noise = MeasurementContext.noise;
  final action = find.widgetWithText(FilledButton, 'Gerar e compartilhar');
  late FakeCompanyRepository companies;
  late FakeMeasurementRepository measurements;
  late Company company;
  late _ReportLoader loader;
  late _ReportShare share;

  setUp(() async {
    companies = FakeCompanyRepository(now: testNow);
    measurements = FakeMeasurementRepository(
      now: testNow,
      companies: companies,
    );
    company = await companies.seed(
      const CompanyInput(
        legalName: 'Indústria Alfa',
        enabledModules: {ModuleType.environmental},
      ),
    );
    loader = _ReportLoader();
    share = _ReportShare();
    loader.load = (request) async => ReportData(company, request, {});
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          companyRepositoryProvider.overrideWithValue(companies),
          clockProvider.overrideWithValue(() => testNow),
          loadReportProvider.overrideWithValue(loader),
          reportShareProvider.overrideWithValue(share),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('pt', 'BR'),
          supportedLocales: const [Locale('pt', 'BR')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: ReportScreen(companyId: company.id),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  void seedReport() {
    final point = measurements.seedPoint(company.id, 'Portão');
    final period = MeasurementPeriod.containing(
      MeasurementFrequency.weekly,
      DateTime(2026, 9, 21),
    );
    loader.load = (request) async => ReportData(company, request, {
      noise: [
        ReportRow(
          period,
          point,
          Measurement(
            id: 'm',
            parameterId: point.id,
            periodStart: period.start,
            value: 0,
            createdAt: testNow,
            updatedAt: testNow,
          ),
          null,
        ),
      ],
    });
  }

  testWidgets('abre no mês atual e exige pelo menos um conteúdo', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('01/09/2026'), findsOneWidget);
    expect(find.text('30/09/2026'), findsOneWidget);
    expect(
      tester
          .widgetList<FilterChip>(find.byType(FilterChip))
          .every((chip) => chip.selected),
      isTrue,
    );
    for (final label in ['Ruídos', 'Resíduos', 'ETE', 'ETA']) {
      await tester.tap(find.widgetWithText(FilterChip, label));
      await tester.pump();
    }
    await tester.tap(action);
    await tester.pumpAndSettle();
    expect(find.text('Selecione pelo menos um conteúdo.'), findsOneWidget);
    expect(loader.requests, isEmpty);
  });

  testWidgets('distingue filtro vazio de falha de geração', (tester) async {
    await open(tester);
    await tester.tap(action);
    await tester.pumpAndSettle();
    expect(
      find.text('Nenhum lançamento para o período e conteúdo selecionados.'),
      findsOneWidget,
    );
    expect(share.reports, isEmpty);

    seedReport();
    share.open = (_) async => throw StateError('Falha de geração simulada');
    await tester.tap(action);
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Não foi possível gerar ou compartilhar a planilha. Tente novamente.',
      ),
      findsOneWidget,
    );
    expect(share.reports, hasLength(1));
  });

  testWidgets(
    'desabilita a ação enquanto compartilha e preserva os filtros ao voltar',
    (tester) async {
      seedReport();
      final closing = Completer<void>();
      share.open = (_) => closing.future;
      await open(tester);
      final eta = find.widgetWithText(FilterChip, 'ETA');
      await tester.tap(eta);
      await tester.pump();
      await tester.tap(action);
      await tester.pump();
      final busy = find.widgetWithText(FilledButton, 'Preparando planilha…');
      expect(tester.widget<FilledButton>(busy).onPressed, isNull);
      expect(tester.widget<FilterChip>(eta).onSelected, isNull);
      expect(share.reports, hasLength(1));
      closing.complete();
      await tester.pumpAndSettle();
      expect(tester.widget<FilterChip>(eta).selected, isFalse);
      expect(find.text('01/09/2026'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(tester.widget<FilledButton>(action).onPressed, isNotNull);
    },
  );
}

class _ReportLoader implements LoadReport {
  late Future<ReportData> Function(ReportRequest) load;
  final requests = <ReportRequest>[];

  @override
  Future<ReportData> call(ReportRequest request) {
    requests.add(request);
    return load(request);
  }
}

class _ReportShare implements ReportShare {
  Future<void> Function(ReportData) open = (_) async {};
  final reports = <ReportData>[];

  @override
  Future<void> share(ReportData report) {
    reports.add(report);
    return open(report);
  }
}
