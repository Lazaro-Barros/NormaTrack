import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/widgets/field_error_text.dart';
import 'package:normatrack/app/widgets/measurement_pair_input_row.dart';

import '../../helpers/pump_widget.dart';
import '../../helpers/text_scalers.dart';

void main() {
  late TextEditingController first;
  late TextEditingController second;
  late int skips;
  late int undos;
  late int changes;

  setUp(() {
    first = TextEditingController();
    second = TextEditingController();
    skips = 0;
    undos = 0;
    changes = 0;
  });

  Widget row({
    String? previous = 'Anterior: 120,0 · 80,0 kg',
    String? firstError,
    String? secondError,
    String? skipped,
    String name = 'Óleo usado',
  }) => MeasurementPairInputRow(
    name: name,
    previousLabel: previous,
    firstController: first,
    secondController: second,
    firstLabel: 'Gerada',
    secondLabel: 'Armazenada',
    unit: 'kg',
    firstFieldLabel: 'Gerada de $name',
    secondFieldLabel: 'Armazenada de $name',
    firstError: firstError,
    secondError: secondError,
    skippedReason: skipped,
    menuLabel: 'Sem medição neste tipo',
    onSkip: () => skips++,
    onUndoSkip: () => undos++,
    onChanged: (_) => changes++,
  );

  testWidgets('nome, anterior, rótulos, unidade e dois campos', (tester) async {
    await pumpComponent(tester, row());
    expect(find.text('Óleo usado'), findsOneWidget);
    expect(find.text('Anterior: 120,0 · 80,0 kg'), findsOneWidget);
    expect(find.text('Gerada'), findsOneWidget);
    expect(find.text('Armazenada'), findsOneWidget);
    expect(find.text('kg'), findsNWidgets(2));
    expect(
      find.bySemanticsLabel(RegExp('Gerada de Óleo usado')),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(RegExp('Armazenada de Óleo usado')),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField).first, '115.5');
    await tester.enterText(find.byType(TextField).last, '95');
    expect(first.text, '115,5');
    expect(second.text, '95');
    expect(changes, 2);
  });

  testWidgets('lado a lado na escala 1', (tester) async {
    await pumpComponent(tester, row());
    final a = tester.getTopLeft(find.byType(TextField).first);
    final b = tester.getTopLeft(find.byType(TextField).last);
    expect(a.dy, b.dy);
    expect(b.dx, greaterThan(a.dx));
  });

  testWidgets('erro abaixo de cada campo, com ícone', (tester) async {
    await pumpComponent(tester, row(secondError: 'Informe a quantidade'));
    expect(find.byType(FieldErrorText), findsOneWidget);
    expect(find.text('Informe a quantidade'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Informe a quantidade')).dx,
      greaterThanOrEqualTo(tester.getTopLeft(find.byType(TextField).last).dx),
    );
  });

  testWidgets('menu marca sem medição', (tester) async {
    await pumpComponent(tester, row());
    await tester.tap(find.byTooltip('Mais opções'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sem medição neste tipo'));
    await tester.pumpAndSettle();
    expect(skips, 1);
  });

  testWidgets('sem medição: motivo, sem campos, Desfazer', (tester) async {
    await pumpComponent(tester, row(skipped: 'Nada gerado'));
    expect(find.text('Sem medição: Nada gerado'), findsOneWidget);
    expect(find.text('Anterior: 120,0 · 80,0 kg'), findsNothing);
    expect(find.byType(TextField), findsNothing);
    expect(find.byTooltip('Mais opções'), findsNothing);
    await tester.tap(find.text('Desfazer'));
    expect(undos, 1);
  });

  for (final (name, scaler) in [
    ('2×', const TextScaler.linear(2)),
    ('não linear', const NonLinearScaler()),
  ]) {
    testWidgets('fonte $name sem estouro (390 de largura)', (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await pumpComponent(
        tester,
        withTextScaler(
          scaler,
          ListView(
            children: [
              row(
                name: 'Lâmpadas fluorescentes e de vapor de mercúrio',
                firstError: 'Valor inválido',
                secondError: 'Informe a quantidade',
              ),
              row(skipped: 'Fábrica parada por manutenção geral'),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('fonte 2× empilha os campos', (tester) async {
    await pumpComponent(
      tester,
      withTextScaler(const TextScaler.linear(2), row()),
    );
    final a = tester.getTopLeft(find.byType(TextField).first);
    final b = tester.getTopLeft(find.byType(TextField).last);
    expect(b.dy, greaterThan(a.dy));
  });
}
