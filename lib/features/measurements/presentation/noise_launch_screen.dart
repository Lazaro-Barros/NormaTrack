import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/router.dart';
import '../../../app/widgets/empty_state.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import 'measurement_providers.dart';
import 'noise_points_screen.dart';
import 'single_value_launch.dart';

/// Lançamento semanal de ruídos (RF-AMB-02): um campo por ponto, valor
/// anterior, aviso de limite, "sem medição" e navegação entre semanas.
class NoiseLaunchScreen extends StatelessWidget {
  const NoiseLaunchScreen({
    super.key,
    required this.companyId,
    required this.slug,
    this.week,
  });

  final String companyId;
  final String slug;

  /// `AAAA-MM-DD` de um dia da semana a abrir (query `semana`).
  final String? week;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.environmental,
    builder: (context, company, _) => SingleValueLaunch(
      company: company,
      period: week,
      spec: LaunchSpec(
        title: 'Ruídos',
        subtitle: company.displayName,
        frequency: MeasurementFrequency.weekly,
        parameters: noisePointsProvider(company.id),
        measurements: noiseMeasurementsProvider(company.id),
        decimals: 1,
        maxIntegerDigits: 4,
        format: formatDecimal,
        fallbackUnit: MeasurementContext.noise.defaultUnit ?? '',
        sectionTitle: 'Pontos de medição',
        itemNoun: 'ponto',
        itemPlural: 'pontos',
        fieldLabel: (i, _) => 'Valor no ponto ${i + 1}',
        loadError: 'Não foi possível carregar os pontos',
        actions: (context, ref) => [
          IconButton(
            icon: const Icon(Icons.tune),
            tooltip: 'Pontos de medição',
            onPressed: () => context.go(AppRoutes.noisePoints(company.id)),
          ),
        ],
        empty: (context, ref, hasActive) => hasActive
            ? const EmptyState(
                icon: Icons.event_busy_outlined,
                title: 'Nenhum ponto nesta semana',
                message:
                    'Os pontos de medição foram cadastrados depois desta '
                    'semana.',
              )
            : EmptyState(
                icon: Icons.graphic_eq,
                title: 'Nenhum ponto de medição',
                message:
                    'Cadastre os lugares onde o ruído é medido, como o portão '
                    'ou a divisa do terreno.',
                actionLabel: 'Cadastrar ponto',
                onAction: () => openPointSheet(context, ref, company.id),
              ),
      ),
    ),
  );
}
