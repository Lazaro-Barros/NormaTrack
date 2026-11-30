import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../companies/domain/company.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../data/local_measurement_repository.dart';
import '../data/local_treatment_station_repository.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_repository.dart';
import '../domain/station_validation.dart';
import '../domain/treatment_station.dart';
import 'station_labels.dart';
import 'station_providers.dart';
import 'station_sheet.dart';

/// Estações de tratamento da empresa (RF-AMB-07): ETE e ETA ativas e
/// desativadas; cadastro numa sheet.
class StationsScreen extends StatelessWidget {
  const StationsScreen({
    super.key,
    required this.companyId,
    required this.slug,
  });

  final String companyId;
  final String slug;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.environmental,
    builder: (context, company, _) => _Stations(company: company),
  );
}

/// Título da seção de cada tipo.
String _sectionTitle(MeasurementContext c) =>
    c == MeasurementContext.water ? 'ETA · água' : 'ETE · efluentes';

class _Stations extends ConsumerWidget {
  const _Stations({required this.company});

  final Company company;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stations = ref.watch(stationsProvider(company.id));
    final list = stations.value;
    final types = MeasurementContext.values.where((c) => c.usesStation);
    // Parâmetros ativos por estação.
    final counts = <String, int>{};
    for (final c in types) {
      final params = ref
          .watch(stationParametersProvider((companyId: company.id, context: c)))
          .value;
      for (final p in params ?? const []) {
        if (p.stationId case final id? when !p.isArchived) {
          counts[id] = (counts[id] ?? 0) + 1;
        }
      }
    }
    void open(TreatmentStation s) =>
        context.go(AppRoutes.station(company.id, s.id));
    Future<void> create() async {
      final result = await openStationSheet(context, ref, company.id);
      if (result == null || !context.mounted) return;
      context.go(AppRoutes.station(company.id, result.stationId));
    }

    final archived = [...?list?.where((s) => s.isArchived)];
    final sections = <Widget>[
      for (final c in types)
        if ([...?list?.where((s) => !s.isArchived && s.context == c)]
            case final group when group.isNotEmpty)
          SectionCard(
            title: _sectionTitle(c),
            caption: '${group.length}',
            children: [
              for (final s in group)
                NavRow(
                  title: s.name,
                  subtitle: stationSubtitle(s, counts[s.id] ?? 0),
                  onTap: () => open(s),
                ),
            ],
          ),
      if (archived.isNotEmpty)
        SectionCard(
          title: 'Desativadas',
          children: [
            for (final s in archived)
              NavRow(
                title: s.name,
                subtitle: archivedStationSubtitle(s),
                onTap: () => open(s),
              ),
          ],
        ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: BandTitle(title: 'ETE e ETA', subtitle: company.displayName),
      ),
      body: switch (stations) {
        _ when list != null && list.isEmpty => EmptyState(
          icon: Icons.water_drop_outlined,
          title: 'Nenhuma estação cadastrada',
          message:
              'Cadastre as estações de tratamento de efluentes (ETE) e de '
              'água (ETA) da empresa.',
          actionLabel: 'Cadastrar estação',
          onAction: create,
        ),
        _ when list != null => ListView(
          padding: AppSpacing.screen.copyWith(top: AppSpacing.lg, bottom: 88),
          children: [
            for (final (i, s) in sections.indexed) ...[
              if (i > 0) const SizedBox(height: AppSpacing.lg),
              s,
            ],
          ],
        ),
        AsyncValue(hasError: true) => const EmptyState(
          icon: Icons.error_outline,
          title: 'Não foi possível carregar as estações',
          message: 'Tente abrir a tela de novo.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
      floatingActionButton: list == null || list.isEmpty
          ? null
          : FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Nova estação'),
              onPressed: create,
            ),
    );
  }
}

/// O que a sheet da estação fez, e em qual estação.
typedef StationSheetResult = ({StationSheetAction action, String stationId});

/// Abre a sheet da estação e executa o que ela pedir, com SnackBar. `null` se
/// nada mudou. Usado pela lista (cadastro) e pela tela da estação (edição).
Future<StationSheetResult?> openStationSheet(
  BuildContext context,
  WidgetRef ref,
  String companyId, {
  TreatmentStation? current,
}) async {
  final repo = ref.read(treatmentStationRepositoryProvider);
  final measurements = ref.read(measurementRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  void snack(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  var locked = false;
  if (current != null) {
    final ids = {
      for (final p
          in await measurements
              .watchParameters(
                companyId,
                current.context,
                includeArchived: true,
              )
              .first)
        if (p.stationId == current.id) p.id,
    };
    locked =
        (await measurements.watchMeasurements(companyId, current.context).first)
            .any((m) => ids.contains(m.parameterId));
  }
  if (!context.mounted) return null;

  var stationId = current?.id;
  Future<StationSheetErrors?> save(StationData data) async {
    final input = TreatmentStationInput(
      name: data.name,
      frequency: data.frequency,
      weekdays: data.weekdays,
    );
    final today = ref.read(todayProvider);
    StationSheetErrors general(String message) =>
        (name: message, frequency: null, weekdays: null);
    try {
      if (current == null) {
        stationId = (await repo.createStation(
          companyId,
          data.context,
          input,
          today: today,
        )).id;
      } else {
        await repo.updateStation(current.id, input, today: today);
      }
      return null;
    } on StationValidationException catch (e) {
      String? message(StationField field) {
        final error = e.errors.where((x) => x.field == field).firstOrNull;
        return switch ((field, error?.type)) {
          (_, null) => null,
          (StationField.name, StationFieldErrorType.duplicate) =>
            'Já existe uma ${data.context.stationLabel} com esse nome',
          (StationField.name, _) => 'Informe o nome',
          (StationField.frequency, StationFieldErrorType.locked) =>
            'Não dá para mudar: já há lançamentos.',
          (StationField.frequency, _) => 'Frequência inválida',
          (StationField.weekdays, _) => 'Marque pelo menos um dia',
        };
      }

      return (
        name: message(StationField.name),
        frequency: message(StationField.frequency),
        weekdays: message(StationField.weekdays),
      );
    } on MeasurementException {
      return general('Não foi possível salvar. Tente de novo.');
    }
  }

  final action = await showStationSheet(
    context,
    current: current,
    frequencyLocked: locked,
    onSave: save,
  );
  final id = stationId;
  if (action == null || id == null) return null;
  switch (action) {
    case StationSheetAction.saved:
      snack(current == null ? 'Estação cadastrada' : 'Estação atualizada');
    case StationSheetAction.archive:
      await repo.archiveStation(id);
      snack('Estação desativada');
    case StationSheetAction.unarchive:
      await repo.unarchiveStation(id);
      snack('Estação reativada');
    case StationSheetAction.delete:
      if (!context.mounted) return null;
      final confirmed = await showConfirmDialog(
        context,
        title: 'Excluir estação?',
        message:
            'Os parâmetros e lançamentos dela também serão excluídos. Isso '
            'não pode ser desfeito.',
        confirmLabel: 'Excluir',
        destructive: true,
      );
      if (!confirmed) return null;
      await repo.deleteStation(id);
      snack('Estação excluída');
  }
  return (action: action, stationId: id);
}
