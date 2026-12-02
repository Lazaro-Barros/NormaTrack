import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../../app/widgets/status_text.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/pending_launch.dart';
import '../domain/treatment_station.dart';
import 'measurement_labels.dart';
import 'measurement_providers.dart';
import 'station_labels.dart';
import 'station_providers.dart';

/// Seção "Automonitoramento" do módulo Ambiental: "Ruídos" (RF-AMB-02) e
/// "Resíduos" (RF-AMB-03/04, uma linha por frequência quando há tipos
/// semanais e mensais, C29), cada uma com a situação dos lançamentos; tocar
/// abre o período pendente mais antigo, ou o atual. Por último, "ETE e ETA"
/// (RF-AMB-07): uma linha por estação ativa, com a situação, e "Estações e parâmetros" para o cadastro.
class MonitoringSection extends ConsumerWidget {
  const MonitoringSection({
    super.key,
    required this.companyId,
    required this.today,
  });

  final String companyId;

  /// Data local, sem hora.
  final DateTime today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(noisePointsProvider(companyId)).value;
    final types = ref.watch(wasteTypesProvider(companyId)).value;
    final pending = ref
        .watch(
          companyPendingLaunchesProvider((companyId: companyId, today: today)),
        )
        .value;

    List<PendingLaunch> pendingOf(
      MeasurementContext c,
      MeasurementFrequency f,
    ) => [...?pending?.where((p) => p.context == c && p.period.frequency == f)];
    DateTime? oldest(List<PendingLaunch> list) => list
        .map((p) => p.period.start)
        .sorted((a, b) => a.compareTo(b))
        .firstOrNull;

    final large =
        MediaQuery.textScalerOf(context).scale(16) >
        16 * NavRow.stackedTextScale;
    Widget row({
      required IconData icon,
      required String title,
      String? subtitle,
      ({String label, StatusTone? tone})? status,
      required VoidCallback onTap,
    }) => NavRow(
      leadingIcon: icon,
      title: title,
      subtitle: subtitle,
      // Fonte grande: a situação desce para baixo do texto (`NavRow`). Senão,
      // ocupa até 40% da tela e a situação longa quebra a linha.
      trailing: status == null
          ? null
          : large
          ? StatusText(label: status.label, tone: status.tone)
          : ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.4,
              ),
              child: StatusText(label: status.label, tone: status.tone),
            ),
      onTap: onTap,
      stackTrailing: true,
    );

    // Ruídos.
    const weekly = MeasurementFrequency.weekly;
    final activePoints = points?.where((p) => !p.isArchived).length;
    final noise = pendingOf(MeasurementContext.noise, weekly);
    final noiseStatus = activePoints == null || pending == null
        ? null
        : monitoringStatus(
            noise,
            activePoints,
            frequency: weekly,
            emptyLabel: 'Nenhum ponto cadastrado',
          );

    // Resíduos: uma linha por frequência com tipos ativos.
    final activeTypes = <MeasurementFrequency, List<MeasurementParameter>>{
      for (final f in MeasurementContext.waste.frequencies)
        f: [...?types?.where((p) => !p.isArchived && p.frequency == f)],
    }..removeWhere((_, list) => list.isEmpty);
    final split = activeTypes.length > 1;

    // ETE e ETA: uma linha por estação ativa (RF-AMB-07, C30).
    final stations = ref.watch(stationsProvider(companyId)).value;
    final activeStations = [...?stations?.where((s) => !s.isArchived)];
    final stationParams = <MeasurementContext, List<MeasurementParameter>?>{
      for (final c in MeasurementContext.values.where((c) => c.usesStation))
        c: ref
            .watch(
              stationParametersProvider((companyId: companyId, context: c)),
            )
            .value,
    };
    Widget stationRow(TreatmentStation s) {
      final active = [
        ...?stationParams[s.context]?.where(
          (p) => p.stationId == s.id && !p.isArchived,
        ),
      ];
      final own = [...?pending?.where((p) => p.stationId == s.id)];
      return row(
        icon: Icons.water_drop_outlined,
        title: s.name,
        subtitle: stationRowSubtitle(s, active.length),
        status: pending == null || stationParams[s.context] == null
            ? null
            : monitoringStatus(
                own,
                active.length,
                frequency: s.frequency,
                emptyLabel: 'Nenhum parâmetro',
              ),
        onTap: () => context.go(
          AppRoutes.stationLaunch(companyId, s.id, period: oldest(own)),
        ),
      );
    }

    return SectionCard(
      title: 'Automonitoramento',
      children: [
        row(
          icon: Icons.graphic_eq,
          title: 'Ruídos',
          subtitle: activePoints == null || activePoints == 0
              ? null
              : pointsSubtitle(activePoints),
          status: noiseStatus,
          onTap: () =>
              context.go(AppRoutes.noise(companyId, week: oldest(noise))),
        ),
        if (types != null && activeTypes.isEmpty)
          row(
            icon: Icons.recycling,
            title: 'Resíduos',
            status: pending == null
                ? null
                : (label: 'Nenhum tipo cadastrado', tone: null),
            onTap: () => context.go(AppRoutes.waste(companyId)),
          )
        else
          for (final MapEntry(key: f, value: list) in activeTypes.entries)
            if (pendingOf(MeasurementContext.waste, f) case final waste)
              row(
                icon: Icons.recycling,
                title: wasteRowTitle(f, split: split),
                subtitle: typesSubtitle(list.length, split ? null : f),
                status: pending == null
                    ? null
                    : monitoringStatus(
                        waste,
                        list.length,
                        frequency: f,
                        emptyLabel: 'Nenhum tipo cadastrado',
                      ),
                onTap: () => context.go(
                  AppRoutes.waste(
                    companyId,
                    frequency: f,
                    period: oldest(waste),
                  ),
                ),
              ),
        if (stations != null && activeStations.isNotEmpty) ...[
          for (final st in activeStations) stationRow(st),
          row(
            icon: Icons.tune,
            title: 'Estações e parâmetros',
            subtitle: stationCount(activeStations.length),
            onTap: () => context.go(AppRoutes.stations(companyId)),
          ),
        ] else
          row(
            icon: Icons.water_drop_outlined,
            title: 'ETE e ETA',
            status: stations == null
                ? null
                : (label: 'Nenhuma estação cadastrada', tone: null),
            onTap: () => context.go(AppRoutes.stations(companyId)),
          ),
      ],
    );
  }
}
