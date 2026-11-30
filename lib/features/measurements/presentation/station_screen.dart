import 'package:collection/collection.dart';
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
import '../domain/measurement_parameter.dart';
import '../domain/measurement_repository.dart';
import '../domain/measurement_validation.dart';
import '../domain/treatment_station.dart';
import 'station_labels.dart';
import 'station_parameter_sheet.dart';
import 'station_providers.dart';
import 'station_sheet.dart';
import 'stations_screen.dart';

/// Uma estação (RF-AMB-07): os parâmetros dela (incluindo um por produto
/// químico), ativos e desativados, e a edição da estação.
class StationScreen extends StatelessWidget {
  const StationScreen({
    super.key,
    required this.companyId,
    required this.slug,
    required this.stationId,
  });

  final String companyId;
  final String slug;
  final String stationId;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.environmental,
    builder: (context, company, _) =>
        _Station(company: company, stationId: stationId),
  );
}

class _Station extends ConsumerWidget {
  const _Station({required this.company, required this.stationId});

  final Company company;
  final String stationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stations = ref.watch(stationsProvider(company.id));
    final station = stations.value?.firstWhereOrNull((s) => s.id == stationId);
    if (station == null) {
      return Scaffold(
        appBar: AppBar(),
        body: switch (stations) {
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
    final params = ref.watch(
      stationParametersProvider((
        companyId: company.id,
        context: station.context,
      )),
    );
    final list = params.value?.where((p) => p.stationId == stationId).toList();
    final active = [...?list?.where((p) => !p.isArchived)];
    final archived = [...?list?.where((p) => p.isArchived)];
    void open([MeasurementParameter? current]) =>
        openStationParameterSheet(context, ref, station, current: current);

    Future<void> edit() async {
      final result = await openStationSheet(
        context,
        ref,
        company.id,
        current: station,
      );
      if (result?.action == StationSheetAction.delete && context.mounted) {
        context.go(AppRoutes.stations(company.id));
      }
    }

    NavRow row(MeasurementParameter p) => NavRow(
      title: p.name,
      subtitle: stationParameterSubtitle(p),
      onTap: () => open(p),
    );

    return Scaffold(
      appBar: AppBar(
        title: BandTitle(title: station.name, subtitle: company.displayName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Editar estação',
            onPressed: edit,
          ),
        ],
      ),
      body: switch (params) {
        _ when list != null && list.isEmpty => EmptyState(
          icon: Icons.science_outlined,
          title: 'Nenhum parâmetro',
          message:
              'Cadastre o que a estação mede e os produtos químicos usados.',
          actionLabel: 'Cadastrar parâmetro',
          onAction: open,
        ),
        _ when list != null => ListView(
          padding: AppSpacing.screen.copyWith(top: AppSpacing.lg, bottom: 88),
          children: [
            if (active.isNotEmpty)
              SectionCard(
                title: 'Parâmetros',
                caption: '${active.length}',
                description: stationDescription(station),
                children: [for (final p in active) row(p)],
              ),
            if (active.isNotEmpty && archived.isNotEmpty)
              const SizedBox(height: AppSpacing.lg),
            if (archived.isNotEmpty)
              SectionCard(
                title: 'Desativados',
                description: active.isEmpty
                    ? stationDescription(station)
                    : null,
                children: [for (final p in archived) row(p)],
              ),
          ],
        ),
        AsyncValue(hasError: true) => const EmptyState(
          icon: Icons.error_outline,
          title: 'Não foi possível carregar os parâmetros',
          message: 'Tente abrir a tela de novo.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
      floatingActionButton: list == null || list.isEmpty
          ? null
          : FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Novo parâmetro'),
              onPressed: open,
            ),
    );
  }
}

/// Abre a sheet do parâmetro da [station] e executa o que ela pedir, com
/// SnackBar.
Future<void> openStationParameterSheet(
  BuildContext context,
  WidgetRef ref,
  TreatmentStation station, {
  MeasurementParameter? current,
}) async {
  final repo = ref.read(measurementRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  void snack(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  Future<StationParameterErrors?> save(StationParameterData data) async {
    try {
      // TODO(RF-AMB-07): o parâmetro cobra a partir do período do cadastro
      // (C26).
      final input = MeasurementParameterInput(
        name: data.name,
        unit: data.unit,
        frequency: station.frequency,
        startDate: current?.startDate ?? ref.read(todayProvider),
        limitMin: data.limitMin,
        limitMax: data.limitMax,
      );
      if (current == null) {
        await repo.createParameter(
          station.companyId,
          station.context,
          input,
          stationId: station.id,
        );
      } else {
        await repo.updateParameter(current.id, input);
      }
      return null;
    } on MeasurementValidationException catch (e) {
      final errors = e.parameterErrors;
      final name = errors.firstWhereOrNull(
        (x) => x.field == ParameterField.name,
      );
      final inverted = errors.any(
        (x) => x.type == ParameterFieldErrorType.limitsInverted,
      );
      return (
        name: switch (name?.type) {
          ParameterFieldErrorType.duplicate =>
            'Já existe um parâmetro com esse nome',
          ParameterFieldErrorType.required => 'Informe o nome',
          _ => inverted ? null : 'Confira os dados do parâmetro',
        },
        limitMax: inverted ? 'Precisa ser maior ou igual ao mínimo' : null,
      );
    } on MeasurementException {
      return (name: 'Não foi possível salvar. Tente de novo.', limitMax: null);
    }
  }

  final action = await showStationParameterSheet(
    context,
    current: current,
    onSave: save,
  );
  if (action == null ||
      current == null && action != StationParameterSheetAction.saved) {
    return;
  }
  switch (action) {
    case StationParameterSheetAction.saved:
      snack(current == null ? 'Parâmetro cadastrado' : 'Parâmetro atualizado');
    case StationParameterSheetAction.archive:
      await repo.archiveParameter(current!.id);
      snack('Parâmetro desativado');
    case StationParameterSheetAction.unarchive:
      await repo.unarchiveParameter(current!.id);
      snack('Parâmetro reativado');
    case StationParameterSheetAction.delete:
      if (!context.mounted) return;
      final confirmed = await showConfirmDialog(
        context,
        title: 'Excluir parâmetro?',
        message:
            'Os lançamentos dele também serão excluídos. Isso não pode ser '
            'desfeito.',
        confirmLabel: 'Excluir',
        destructive: true,
      );
      if (!confirmed) return;
      await repo.deleteParameter(current!.id);
      snack('Parâmetro excluído');
  }
}
