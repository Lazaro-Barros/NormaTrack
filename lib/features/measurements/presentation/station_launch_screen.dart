import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/notice_banner.dart';
import '../../companies/domain/company.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../domain/measurement_frequency.dart';
import '../domain/treatment_station.dart';
import 'single_value_launch.dart';
import 'station_labels.dart';
import 'station_providers.dart';

/// Lançamento de uma estação de ETE ou ETA (RF-AMB-07): um campo por
/// parâmetro no período da frequência da estação, com até duas casas. Na ETA
/// o período é o dia; o dia fora dos dias de medição avisa e aceita
/// lançamento opcional (C31).
class StationLaunchScreen extends StatelessWidget {
  const StationLaunchScreen({
    super.key,
    required this.companyId,
    required this.slug,
    required this.stationId,
    this.period,
  });

  final String companyId;
  final String slug;
  final String stationId;

  /// `AAAA-MM-DD` de um dia do período a abrir (query `periodo`).
  final String? period;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.environmental,
    builder: (context, company, _) =>
        _Launch(company: company, stationId: stationId, period: period),
  );
}

class _Launch extends ConsumerWidget {
  const _Launch({
    required this.company,
    required this.stationId,
    required this.period,
  });

  final Company company;
  final String stationId;
  final String? period;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stations = ref.watch(stationsProvider(company.id));
    final station = stations.value?.firstWhereOrNull((s) => s.id == stationId);
    if (station == null || station.isArchived) {
      return Scaffold(
        appBar: AppBar(),
        body: switch (stations) {
          _ when station != null => EmptyState(
            icon: Icons.water_drop_outlined,
            title: 'Estação desativada',
            message: 'Reative a estação para lançar medições.',
            actionLabel: 'Abrir estação',
            onAction: () =>
                context.push(AppRoutes.station(company.id, station.id)),
          ),
          AsyncValue(hasValue: true) => EmptyState(
            icon: Icons.water_drop_outlined,
            title: 'Estação não encontrada',
            message: 'Ela pode ter sido excluída.',
            actionLabel: 'Voltar',
            onAction: () => context.go(AppRoutes.stations(company.id)),
          ),
          AsyncValue(hasError: true) => const EmptyState(
            icon: Icons.error_outline,
            title: 'Não foi possível carregar a estação',
            message: 'Tente abrir a tela de novo.',
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      );
    }
    return SingleValueLaunch(
      // A estação e a frequência não mudam com a tela aberta (travada com
      // lançamentos); a chave refaz o estado se a tela passar a outra estação.
      key: ValueKey(station.id),
      company: company,
      period: period,
      spec: _spec(context, station),
    );
  }

  LaunchSpec _spec(BuildContext context, TreatmentStation station) {
    final key = (
      companyId: company.id,
      context: station.context,
      stationId: station.id,
    );
    return LaunchSpec(
      title: station.name,
      subtitle: company.displayName,
      frequency: station.frequency,
      parameters: stationLaunchParametersProvider(key),
      measurements: stationMeasurementsProvider((
        companyId: company.id,
        context: station.context,
      )),
      decimals: station.context.valueDecimals,
      maxIntegerDigits: 6,
      fieldWidth: 152,
      format: formatMeasure,
      fallbackUnit: '',
      sectionTitle: 'Parâmetros',
      itemNoun: 'parâmetro',
      itemPlural: 'parâmetros',
      fieldLabel: (_, p) => 'Valor de ${p.name}',
      loadError: 'Não foi possível carregar os parâmetros',
      periodSubtitle: stationPeriodSubtitle,
      actions: (context, ref) => [
        IconButton(
          icon: const Icon(Icons.tune),
          tooltip: 'Parâmetros da estação',
          onPressed: () =>
              context.push(AppRoutes.station(company.id, station.id)),
        ),
      ],
      banner: (period) =>
          station.frequency == MeasurementFrequency.daily &&
              !station.chargesOn(period)
          ? const NoticeBanner(
              tone: StatusTone.closed,
              icon: Icons.info_outline,
              message:
                  'Sem medição prevista neste dia. Lance só se o dia foi '
                  'medido.',
            )
          : null,
      empty: (context, ref, hasActive) => hasActive
          ? const EmptyState(
              icon: Icons.event_busy_outlined,
              title: 'Nenhum parâmetro neste período',
              message: 'Os parâmetros foram cadastrados depois dele.',
            )
          : EmptyState(
              icon: Icons.science_outlined,
              title: 'Estação sem parâmetros',
              message: 'Cadastre o que a estação mede para lançar.',
              actionLabel: 'Abrir estação',
              onAction: () =>
                  context.push(AppRoutes.station(company.id, station.id)),
            ),
    );
  }
}
