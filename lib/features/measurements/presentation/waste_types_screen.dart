import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/providers.dart';
import '../../companies/domain/company.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../data/local_measurement_repository.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/measurement_repository.dart';
import '../domain/measurement_validation.dart';
import '../domain/waste_class.dart';
import 'measurement_labels.dart';
import 'measurement_providers.dart';
import 'waste_type_sheet.dart';

/// Tipos de resíduo da empresa (RF-AMB-03/04): ativos agrupados por classe e
/// desativados; cadastro e edição numa sheet.
class WasteTypesScreen extends StatelessWidget {
  const WasteTypesScreen({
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
    builder: (context, company, _) => _WasteTypes(company: company),
  );
}

class _WasteTypes extends ConsumerWidget {
  const _WasteTypes({required this.company});

  final Company company;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final types = ref.watch(wasteTypesProvider(company.id));
    final list = types.value;
    final active = [...?list?.where((p) => !p.isArchived)];
    final archived = [...?list?.where((p) => p.isArchived)];
    final byClass = active.groupListsBy((p) => p.wasteClass);
    void open([MeasurementParameter? current]) =>
        openWasteTypeSheet(context, ref, company.id, current: current);

    final sections = <Widget>[
      for (final c in WasteClass.values)
        if (byClass[c] case final group?)
          SectionCard(
            title: wasteClassTitle(c),
            caption: '${group.length}',
            children: [
              for (final p in group)
                NavRow(
                  title: p.name,
                  subtitle: p.frequency.label,
                  onTap: () => open(p),
                ),
            ],
          ),
      if (archived.isNotEmpty)
        SectionCard(
          title: 'Desativados',
          children: [
            for (final p in archived)
              NavRow(
                title: p.name,
                subtitle: [?p.wasteClass?.label, p.frequency.label].join(' · '),
                onTap: () => open(p),
              ),
          ],
        ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: BandTitle(
          title: 'Tipos de resíduo',
          subtitle: company.displayName,
        ),
      ),
      body: switch (types) {
        _ when list != null && list.isEmpty => EmptyState(
          icon: Icons.recycling,
          title: 'Nenhum tipo de resíduo',
          message:
              'Cadastre os resíduos que a empresa gera, como óleo usado, '
              'papelão ou entulho.',
          actionLabel: 'Cadastrar tipo',
          onAction: open,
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
          title: 'Não foi possível carregar os tipos',
          message: 'Tente abrir a tela de novo.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
      floatingActionButton: list == null || list.isEmpty
          ? null
          : FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Novo tipo'),
              onPressed: open,
            ),
    );
  }
}

/// Abre a sheet do tipo de resíduo e executa o que ela pedir, com SnackBar.
/// Usado pela tela de tipos e pelo lançamento (cadastro do primeiro tipo, já
/// com a [frequency] da tela).
Future<void> openWasteTypeSheet(
  BuildContext context,
  WidgetRef ref,
  String companyId, {
  MeasurementParameter? current,
  MeasurementFrequency frequency = MeasurementFrequency.weekly,
}) async {
  final repo = ref.read(measurementRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  const waste = MeasurementContext.waste;
  void snack(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  final locked =
      current != null &&
      (await repo.watchMeasurements(companyId, waste).first).any(
        (m) => m.parameterId == current.id,
      );
  if (!context.mounted) return;

  Future<String?> save(WasteTypeData data) async {
    try {
      if (current == null) {
        final today = ref.read(clockProvider)().toLocal();
        // TODO(RF-AMB-03): o tipo cobra a partir do período do cadastro (C26).
        await repo.createParameter(
          companyId,
          waste,
          MeasurementParameterInput(
            name: data.name,
            unit: waste.defaultUnit,
            frequency: data.frequency,
            startDate: DateTime(today.year, today.month, today.day),
            wasteClass: data.wasteClass,
          ),
        );
      } else {
        final input = current.toInput();
        await repo.updateParameter(
          current.id,
          MeasurementParameterInput(
            name: data.name,
            unit: input.unit,
            frequency: data.frequency,
            startDate: input.startDate,
            wasteClass: data.wasteClass,
          ),
        );
      }
      return null;
    } on MeasurementValidationException catch (e) {
      final nameError = e.parameterErrors
          .where((x) => x.field == ParameterField.name)
          .firstOrNull;
      return switch (nameError?.type) {
        ParameterFieldErrorType.duplicate => 'Já existe um tipo com esse nome',
        ParameterFieldErrorType.required => 'Informe o nome',
        _ => 'Confira os dados do tipo',
      };
    } on MeasurementException {
      return 'Não foi possível salvar. Tente de novo.';
    }
  }

  final action = await showWasteTypeSheet(
    context,
    current: current,
    initialFrequency: frequency,
    frequencyLocked: locked,
    onSave: save,
  );
  if (action == null ||
      current == null && action != WasteTypeSheetAction.saved) {
    return;
  }
  switch (action) {
    case WasteTypeSheetAction.saved:
      snack(current == null ? 'Tipo cadastrado' : 'Tipo atualizado');
    case WasteTypeSheetAction.archive:
      await repo.archiveParameter(current!.id);
      snack('Tipo desativado');
    case WasteTypeSheetAction.unarchive:
      await repo.unarchiveParameter(current!.id);
      snack('Tipo reativado');
    case WasteTypeSheetAction.delete:
      if (!context.mounted) return;
      final confirmed = await showConfirmDialog(
        context,
        title: 'Excluir tipo?',
        message:
            'Os lançamentos deste tipo também serão excluídos. Isso não pode '
            'ser desfeito.',
        confirmLabel: 'Excluir',
        destructive: true,
      );
      if (!confirmed) return;
      await repo.deleteParameter(current!.id);
      snack('Tipo excluído');
  }
}
