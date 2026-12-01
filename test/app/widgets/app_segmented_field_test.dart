import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/widgets/app_segmented_field.dart';

import '../../helpers/pump_widget.dart';
import '../../helpers/text_scalers.dart';

void main() {
  Widget field({
    String? selected,
    ValueChanged<String>? onChanged,
    String? error,
    String? helper,
  }) => AppSegmentedField<String>(
    label: 'Classe',
    required: true,
    segments: const {'i': 'I', 'iia': 'II-A', 'iib': 'II-B'},
    selected: selected,
    onChanged: onChanged,
    helperText: helper,
    errorText: error,
  );

  testWidgets('rótulo com *, segmentos e escolha', (tester) async {
    String? picked;
    await pumpComponent(tester, field(onChanged: (v) => picked = v));
    expect(find.text('Classe *'), findsOneWidget);
    for (final s in ['I', 'II-A', 'II-B']) {
      expect(find.text(s), findsOneWidget);
    }
    await tester.tap(find.text('II-A'));
    expect(picked, 'iia');
  });

  testWidgets('tocar no selecionado não limpa a escolha', (tester) async {
    String? picked;
    await pumpComponent(
      tester,
      field(selected: 'i', onChanged: (v) => picked = v),
    );
    await tester.tap(find.text('I'));
    expect(picked, isNull);
  });

  testWidgets('erro com ícone e ajuda abaixo', (tester) async {
    await pumpComponent(
      tester,
      field(onChanged: (_) {}, error: 'Escolha a classe', helper: 'Ajuda'),
    );
    expect(find.text('Escolha a classe'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.text('Ajuda'), findsOneWidget);
  });

  testWidgets('sem onChanged fica desabilitado', (tester) async {
    await pumpComponent(tester, field(selected: 'i'));
    final button = tester.widget<SegmentedButton<String>>(
      find.byType(SegmentedButton<String>),
    );
    expect(button.onSelectionChanged, isNull);
    // O escolhido continua marcado com a cor suave do tema.
    final context = tester.element(find.byType(SegmentedButton<String>));
    final scheme = Theme.of(context).colorScheme;
    final style = button.style!;
    expect(
      style.backgroundColor!.resolve({
        WidgetState.selected,
        WidgetState.disabled,
      }),
      scheme.primaryContainer,
    );
    expect(style.backgroundColor!.resolve({WidgetState.disabled}), isNull);
  });

  SegmentedButton<String> button(WidgetTester tester) =>
      tester.widget(find.byType(SegmentedButton<String>));

  testWidgets('rótulos curtos ficam lado a lado', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpComponent(tester, field(onChanged: (_) {}));
    expect(button(tester).direction, Axis.horizontal);
    expect(
      tester.getTopLeft(find.text('I')).dy,
      tester.getTopLeft(find.text('II-B')).dy,
    );
  });

  testWidgets('rótulo que não cabe empilha, sem quebrar a palavra', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    String? picked;
    await pumpComponent(
      tester,
      withTextScaler(
        const TextScaler.linear(2),
        AppSegmentedField<String>(
          label: 'Frequência',
          segments: const {'w': 'Semanal', 'b': 'Quinzenal', 'm': 'Mensal'},
          selected: 'w',
          onChanged: (v) => picked = v,
        ),
      ),
    );
    expect(button(tester).direction, Axis.vertical);
    // Uma linha por rótulo.
    final one = tester.getSize(find.text('Mensal')).height;
    expect(tester.getSize(find.text('Quinzenal')).height, one);
    expect(
      tester.getTopLeft(find.text('Quinzenal')).dy,
      greaterThan(tester.getBottomLeft(find.text('Semanal')).dy),
    );
    await tester.tap(find.text('Quinzenal'));
    expect(picked, 'b');
    expect(tester.takeException(), isNull);
  });

  testWidgets('fonte 2× sem estouro (390 de largura)', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpComponent(
      tester,
      withTextScaler(
        const TextScaler.linear(2),
        field(
          onChanged: (_) {},
          error: 'Escolha a classe',
          helper: 'Não perigosos, não inertes: se decompõem ou se dissolvem.',
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
