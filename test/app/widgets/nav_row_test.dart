import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:normatrack/app/widgets/nav_row.dart';

import '../../helpers/pump_widget.dart';

void main() {
  testWidgets('sem onTap não tem chevron', (tester) async {
    await pumpComponent(
      tester,
      const NavRow(title: 'Ambiental', subtitle: 'Licenças'),
    );

    expect(find.text('Ambiental'), findsOneWidget);
    expect(find.text('Licenças'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsNothing);
  });

  testWidgets('com onTap tem chevron e tocar chama', (tester) async {
    var taps = 0;
    await pumpComponent(
      tester,
      NavRow(
        leadingIcon: Icons.eco_outlined,
        title: 'Ambiental',
        trailing: const Text('Em dia'),
        onTap: () => taps++,
      ),
    );

    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    expect(find.byIcon(Icons.eco_outlined), findsOneWidget);
    expect(find.text('Em dia'), findsOneWidget);
    await tester.tap(find.text('Ambiental'));
    expect(taps, 1);
  });

  group('stackTrailing', () {
    Widget row() => const NavRow(
      title: 'SAAE de Jucas',
      subtitle: 'ETA · seg, ter · 3 parâmetros',
      trailing: Text('1 dia atrasado'),
      stackTrailing: true,
    );

    testWidgets('fonte normal: a situação fica à direita', (tester) async {
      await pumpComponent(tester, row());
      expect(
        tester.getTopLeft(find.text('1 dia atrasado')).dy,
        lessThan(
          tester.getBottomLeft(find.text('ETA · seg, ter · 3 parâmetros')).dy,
        ),
      );
    });

    testWidgets('fonte 2×: a situação desce para baixo do subtítulo', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpComponent(tester, row());
      final subtitle = tester.getBottomLeft(
        find.text('ETA · seg, ter · 3 parâmetros'),
      );
      final status = tester.getTopLeft(find.text('1 dia atrasado'));
      expect(status.dy, greaterThanOrEqualTo(subtitle.dy));
      expect(status.dx, tester.getTopLeft(find.text('SAAE de Jucas')).dx);
      expect(tester.takeException(), isNull);
    });
  });
}
