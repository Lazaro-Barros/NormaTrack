import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/widgets/app_multi_choice_field.dart';

import '../../helpers/pump_widget.dart';
import '../../helpers/text_scalers.dart';

void main() {
  const days = {
    1: 'Seg',
    2: 'Ter',
    3: 'Qua',
    4: 'Qui',
    5: 'Sex',
    6: 'Sáb',
    7: 'Dom',
  };

  Widget field({
    Set<int> selected = const {},
    ValueChanged<Set<int>>? onChanged,
    String? error,
    String? helper,
  }) => AppMultiChoiceField<int>(
    label: 'Dias de medição',
    required: true,
    options: days,
    semanticLabels: const {1: 'segunda-feira'},
    selected: selected,
    onChanged: onChanged,
    helperText: helper,
    errorText: error,
  );

  FilterChip chip(WidgetTester tester, String label) =>
      tester.widget(find.widgetWithText(FilterChip, label));

  testWidgets('rótulo com *, opções na ordem e as escolhidas', (tester) async {
    await pumpComponent(tester, field(selected: {1, 6}, onChanged: (_) {}));
    expect(find.text('Dias de medição *'), findsOneWidget);
    final labels = [
      for (final c in tester.widgetList<FilterChip>(find.byType(FilterChip)))
        (c.label as Text).data,
    ];
    expect(labels, days.values);
    expect(chip(tester, 'Seg').selected, isTrue);
    expect(chip(tester, 'Sáb').selected, isTrue);
    expect(chip(tester, 'Ter').selected, isFalse);
  });

  testWidgets('tocar marca e desmarca, devolvendo o conjunto novo', (
    tester,
  ) async {
    var selected = {1, 2};
    await pumpComponent(
      tester,
      StatefulBuilder(
        builder: (context, setState) => field(
          selected: selected,
          onChanged: (v) => setState(() => selected = v),
        ),
      ),
    );
    await tester.tap(find.widgetWithText(FilterChip, 'Qua'));
    await tester.pumpAndSettle();
    expect(selected, {1, 2, 3});
    await tester.tap(find.widgetWithText(FilterChip, 'Seg'));
    await tester.pumpAndSettle();
    expect(selected, {2, 3});
    expect(chip(tester, 'Seg').selected, isFalse);
  });

  testWidgets('texto claro na escolhida e área de toque de 48', (tester) async {
    await pumpComponent(tester, field(selected: {1}, onChanged: (_) {}));
    final scheme = Theme.of(tester.element(find.byType(FilterChip).first))
        .colorScheme;
    expect(chip(tester, 'Seg').labelStyle!.color, scheme.onPrimary);
    expect(chip(tester, 'Ter').labelStyle!.color, scheme.onSurface);
    expect(
      tester.getSize(find.widgetWithText(FilterChip, 'Seg')).height,
      greaterThanOrEqualTo(48),
    );
  });

  testWidgets('leitor de tela usa o rótulo por extenso', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpComponent(tester, field(onChanged: (_) {}));
    expect(find.bySemanticsLabel('segunda-feira'), findsOneWidget);
    expect(find.bySemanticsLabel('Dias de medição'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('erro com ícone e ajuda abaixo', (tester) async {
    await pumpComponent(
      tester,
      field(
        onChanged: (_) {},
        error: 'Marque pelo menos um dia',
        helper: 'Ajuda',
      ),
    );
    expect(find.text('Marque pelo menos um dia'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.text('Ajuda'), findsOneWidget);
  });

  testWidgets('sem onChanged fica desabilitado, com a escolha visível', (
    tester,
  ) async {
    await pumpComponent(tester, field(selected: {1}));
    final c = chip(tester, 'Seg');
    expect(c.onSelected, isNull);
    final scheme = Theme.of(tester.element(find.byType(FilterChip).first))
        .colorScheme;
    expect(
      c.color!.resolve({WidgetState.selected, WidgetState.disabled}),
      scheme.primaryContainer,
    );
    expect(c.labelStyle!.color, scheme.primary);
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
          field(
            selected: {1, 2, 3, 4, 5, 6, 7},
            onChanged: (_) {},
            error: 'Marque pelo menos um dia',
            helper: 'Nos dias não marcados o app não cobra lançamento.',
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
