import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/widgets/section_card.dart';

import '../../helpers/pump_widget.dart';

void main() {
  testWidgets('título, legenda, descrição e uma divisória a menos', (
    tester,
  ) async {
    await pumpComponent(
      tester,
      const SectionCard(
        title: 'Órgãos',
        caption: '3 de 9 se aplicam',
        description: 'Toque em um órgão.',
        children: [Text('a'), Text('b'), Text('c')],
      ),
    );

    expect(find.text('Órgãos'), findsOneWidget);
    expect(find.text('3 de 9 se aplicam'), findsOneWidget);
    expect(find.text('Toque em um órgão.'), findsOneWidget);
    expect(find.byType(Divider), findsNWidgets(2));
    expect(find.byType(Card), findsOneWidget);
  });

  testWidgets('legenda à direita na mesma linha quando cabe', (tester) async {
    await pumpComponent(
      tester,
      const SectionCard(title: 'Ativos', caption: '4', children: [Text('a')]),
    );
    final title = tester.getRect(find.text('Ativos'));
    final caption = tester.getRect(find.text('4'));
    expect(caption.left, greaterThan(title.right));
    expect(caption.bottom, title.bottom);
  });

  testWidgets('título longo com legenda não estoura', (tester) async {
    await pumpComponent(
      tester,
      const SectionCard(
        title: 'Classe II-A · não perigosos, não inertes',
        caption: '2 de 2',
        children: [Text('a')],
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('2 de 2'), findsOneWidget);
  });
}
