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
import 'measurement_labels.dart';
import 'measurement_providers.dart';
import 'station_labels.dart';
import 'station_providers.dart';

/// Seção "Automonitoramento" do módulo Ambiental: "Ruídos" (RF-AMB-02) e
/// "Resíduos" (RF-AMB-03/04, uma linha por frequência quando há tipos
/// semanais e mensais, C29), cada uma com a situação dos lançamentos; tocar
/// abre o período pendente mais antigo, ou o atual. Por último, "ETE e ETA"
/// (RF-AMB-07), que abre as estações.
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
      // Até 40% da tela: a situação longa ("2 semanas atrasadas") quebra a
      // linha em vez de estourar com a fonte do sistema grande.
      trailing: status == null
          ? null
          : ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.4,
              ),
              child: StatusText(label: status.label, tone: status.tone),
            ),
      onTap: onTap,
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

    // TODO(RF-AMB-07): uma linha por estação, com a situação, na task 020.
    final stations = ref.watch(stationsProvider(companyId)).value;
    final activeStations = stations?.where((s) => !s.isArchived).length;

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
        row(
          icon: Icons.water_drop_outlined,
          title: 'ETE e ETA',
          subtitle: activeStations == null || activeStations == 0
              ? null
              : stationCount(activeStations),
          status: activeStations == 0
              ? (label: 'Nenhuma estação cadastrada', tone: null)
              : null,
          onTap: () => context.go(AppRoutes.stations(companyId)),
        ),
      ],
    );
  }
}
