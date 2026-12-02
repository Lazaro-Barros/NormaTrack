import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/router.dart';
import 'package:normatrack/features/update/domain/update.dart';
import 'package:normatrack/features/update/presentation/update_flow.dart';

import '../../../helpers/fake_update.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late FakeUpdateSource source;
  late FakeUpdateInstaller installer;
  late FakeUpdateSettings settings;

  setUp(() {
    source = FakeUpdateSource();
    installer = FakeUpdateInstaller();
    settings = FakeUpdateSettings();
  });

  // Checou há pouco: a checagem automática ao abrir não atrapalha a manual.
  Future<void> pumpSettings(WidgetTester tester) {
    settings.lastCheck = testNow.subtract(const Duration(hours: 1));
    return pumpApp(
      tester,
      updateSource: source,
      updateInstaller: installer,
      updateSettings: settings,
      initialLocation: AppRoutes.settings,
    );
  }

  Future<void> tapCheck(WidgetTester tester) async {
    await tester.scrollUntilVisible(
      find.text('Procurar atualização'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Procurar atualização'));
    await tester.pumpAndSettle();
  }

  group('formatMegabytes', () {
    test('vírgula decimal', () {
      expect(formatMegabytes(24762368), '23,6 MB');
      expect(formatMegabytes(1048576), '1,0 MB');
    });
  });

  group('Ajustes > Sobre', () {
    testWidgets('mostra a versão instalada', (tester) async {
      await pumpSettings(tester);
      await tester.scrollUntilVisible(
        find.text('Versão 1.0.0'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Sobre'), findsOneWidget);
      expect(find.text('Versão 1.0.0'), findsOneWidget);
    });

    testWidgets('já na versão mais recente', (tester) async {
      source.info = fakeRelease('1.0.0');
      await pumpSettings(tester);
      await tapCheck(tester);

      expect(find.text('Você está na versão mais recente'), findsOneWidget);
      expect(find.text('Versão 1.0.0 disponível'), findsNothing);
      expect(settings.lastCheck, testNow);
    });

    testWidgets('sem conexão mostra a mensagem', (tester) async {
      source.failure = UpdateCheckFailure.network;
      await pumpSettings(tester);
      await tapCheck(tester);

      expect(
        find.text('Sem conexão. Verifique a internet e tente de novo.'),
        findsOneWidget,
      );
    });

    testWidgets('limite do GitHub tem mensagem', (tester) async {
      source.failure = UpdateCheckFailure.rateLimited;
      await pumpSettings(tester);
      await tapCheck(tester);
      expect(
        find.text('O GitHub limitou as consultas. Tente de novo mais tarde.'),
        findsOneWidget,
      );
    });

    testWidgets('resposta inválida tem mensagem', (tester) async {
      source.failure = UpdateCheckFailure.invalidResponse;
      await pumpSettings(tester);
      await tapCheck(tester);
      expect(
        find.text('Não foi possível verificar a atualização.'),
        findsOneWidget,
      );
    });

    testWidgets('versão nova: confirmar baixa e abre o instalador', (
      tester,
    ) async {
      source.info = fakeRelease();
      await pumpSettings(tester);
      await tapCheck(tester);

      expect(find.text('Versão 1.0.1 disponível'), findsOneWidget);
      expect(find.textContaining('Você está na versão 1.0.0.'), findsOneWidget);
      expect(find.textContaining('23,6 MB'), findsOneWidget);

      await tester.tap(find.text('Atualizar'));
      await tester.pump();
      expect(installer.installed.single, fakeRelease());
      expect(find.text('Baixando a versão 1.0.1'), findsOneWidget);

      installer.emit(
        const InstallProgress(InstallPhase.downloading, percent: 42),
      );
      await tester.pump();
      expect(find.text('42%'), findsOneWidget);

      installer.emit(const InstallProgress(InstallPhase.installing));
      await tester.pumpAndSettle();
      expect(find.text('Baixando a versão 1.0.1'), findsNothing);
    });

    testWidgets('"Agora não" não baixa nada', (tester) async {
      source.info = fakeRelease();
      await pumpSettings(tester);
      await tapCheck(tester);

      await tester.tap(find.text('Agora não'));
      await tester.pumpAndSettle();
      expect(installer.installed, isEmpty);
      expect(find.text('Versão 1.0.1 disponível'), findsNothing);
    });

    testWidgets('cancelar o download fecha o diálogo', (tester) async {
      source.info = fakeRelease();
      await pumpSettings(tester);
      await tapCheck(tester);
      await tester.tap(find.text('Atualizar'));
      await tester.pump();

      await tester.tap(find.text('Cancelar'));
      await tester.pumpAndSettle();
      expect(installer.cancelCalls, 1);
      expect(find.text('Baixando a versão 1.0.1'), findsNothing);
      expect(find.text('Não foi possível atualizar'), findsNothing);
    });

    testWidgets('falha no download oferece tentar de novo', (tester) async {
      source.info = fakeRelease();
      await pumpSettings(tester);
      await tapCheck(tester);
      await tester.tap(find.text('Atualizar'));
      await tester.pump();

      installer.emit(const InstallProgress(InstallPhase.failed, message: 'x'));
      await tester.pumpAndSettle();
      expect(find.text('Não foi possível atualizar'), findsOneWidget);

      await tester.tap(find.text('Tentar de novo'));
      await tester.pump();
      expect(installer.installed, hasLength(2));
      expect(find.text('Baixando a versão 1.0.1'), findsOneWidget);

      installer.emit(const InstallProgress(InstallPhase.installing));
      await tester.pumpAndSettle();
    });

    testWidgets('falta de permissão orienta e oferece tentar de novo', (
      tester,
    ) async {
      source.info = fakeRelease();
      await pumpSettings(tester);
      await tapCheck(tester);
      await tester.tap(find.text('Atualizar'));
      await tester.pump();

      installer.emit(const InstallProgress(InstallPhase.permissionDenied));
      await tester.pumpAndSettle();
      expect(find.text('Permita a instalação'), findsOneWidget);

      await tester.tap(find.text('Fechar'));
      await tester.pumpAndSettle();
      expect(installer.installed, hasLength(1));
      expect(find.text('Permita a instalação'), findsNothing);
    });
  });

  group('checagem ao abrir o app', () {
    testWidgets('versão nova aparece no diálogo e grava a data', (
      tester,
    ) async {
      source.info = fakeRelease();
      await pumpApp(
        tester,
        updateSource: source,
        updateInstaller: installer,
        updateSettings: settings,
      );

      expect(find.text('Versão 1.0.1 disponível'), findsOneWidget);
      expect(settings.lastCheck, testNow);
    });

    testWidgets('checou há menos de 24 horas: não consulta', (tester) async {
      source.info = fakeRelease();
      settings.lastCheck = testNow.subtract(const Duration(hours: 3));
      await pumpApp(
        tester,
        updateSource: source,
        updateInstaller: installer,
        updateSettings: settings,
      );

      expect(source.calls, 0);
      expect(find.text('Versão 1.0.1 disponível'), findsNothing);
    });

    testWidgets('checou há mais de 24 horas: consulta', (tester) async {
      source.info = fakeRelease();
      settings.lastCheck = testNow.subtract(const Duration(hours: 25));
      await pumpApp(
        tester,
        updateSource: source,
        updateInstaller: installer,
        updateSettings: settings,
      );

      expect(source.calls, 1);
      expect(find.text('Versão 1.0.1 disponível'), findsOneWidget);
    });

    testWidgets('falha é silenciosa e não grava a data', (tester) async {
      source.failure = UpdateCheckFailure.network;
      await pumpApp(
        tester,
        updateSource: source,
        updateInstaller: installer,
        updateSettings: settings,
      );

      expect(find.textContaining('Sem conexão'), findsNothing);
      expect(find.text('Painel'), findsWidgets);
      expect(settings.lastCheck, isNull);
    });

    testWidgets('release igual ao instalado não aparece', (tester) async {
      source.info = fakeRelease('1.0.0');
      await pumpApp(
        tester,
        updateSource: source,
        updateInstaller: installer,
        updateSettings: settings,
      );

      expect(find.textContaining('disponível'), findsNothing);
      expect(settings.lastCheck, testNow);
    });
  });
}
