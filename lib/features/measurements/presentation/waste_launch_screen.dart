import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/measurement_pair_input_row.dart';
import '../../../app/widgets/period_navigator.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../../core/utils/date_format.dart';
import '../../companies/domain/company.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../data/local_measurement_repository.dart';
import '../domain/measurement.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/measurement_period.dart';
import '../domain/measurement_repository.dart';
import '../domain/measurement_validation.dart';
import '../domain/waste_class.dart';
import 'launch_rows.dart';
import 'measurement_labels.dart';
import 'measurement_providers.dart';
import 'skip_reason_sheet.dart';
import 'waste_types_screen.dart';

/// Lançamento de resíduos de uma frequência (RF-AMB-03/04): um card por
/// classe, gerada e armazenada por tipo (as duas juntas, C29), valor
/// anterior, "sem medição" e navegação entre períodos.
class WasteLaunchScreen extends StatelessWidget {
  const WasteLaunchScreen({
    super.key,
    required this.companyId,
    required this.slug,
    this.frequency,
    this.period,
  });

  final String companyId;
  final String slug;

  /// Query `frequencia` (`semanal` | `mensal`); outro valor = semanal.
  final String? frequency;

  /// `AAAA-MM-DD` de um dia do período a abrir (query `periodo`).
  final String? period;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.environmental,
    builder: (context, company, _) => _WasteLaunch(
      company: company,
      frequency: AppRoutes.frequencyFromSlug(frequency),
      period: period,
    ),
  );
}

/// O que está digitado para um tipo no período exibido.
class _Draft {
  _Draft(Measurement? saved)
    : generated = TextEditingController(text: _text(saved?.value)),
      stored = TextEditingController(text: _text(saved?.stored)),
      skipReason = saved != null && saved.value == null ? saved.note : null;

  static String _text(double? v) => v == null ? '' : formatDecimal(v);

  final TextEditingController generated;
  final TextEditingController stored;
  String? skipReason;
  String? generatedError;
  String? storedError;

  bool get isEmpty =>
      skipReason == null &&
      generated.text.trim().isEmpty &&
      stored.text.trim().isEmpty;

  static double? _parse(TextEditingController c) =>
      c.text.trim().isEmpty ? null : parseDecimal(c.text) ?? double.nan;

  /// `null` = vazio; texto que não é número fica com valor `NaN`.
  MeasurementEntry? get entry {
    final skip = skipReason;
    if (skip != null) return MeasurementEntry(note: skip);
    if (isEmpty) return null;
    return MeasurementEntry(value: _parse(generated), stored: _parse(stored));
  }

  void clearErrors() {
    generatedError = null;
    storedError = null;
  }

  void dispose() {
    generated.dispose();
    stored.dispose();
  }
}

/// O que está salvo, no formato comparável com [_Draft.entry] (a observação
/// junto de um valor não aparece na tela e é preservada ao salvar).
MeasurementEntry? _savedEntry(Measurement? m) => switch (m) {
  null => null,
  Measurement(:final value?) => MeasurementEntry(
    value: value,
    stored: m.stored,
  ),
  Measurement(:final note) => MeasurementEntry(note: note),
};

class _WasteLaunch extends ConsumerStatefulWidget {
  const _WasteLaunch({
    required this.company,
    required this.frequency,
    required this.period,
  });

  final Company company;
  final MeasurementFrequency frequency;
  final String? period;

  @override
  ConsumerState<_WasteLaunch> createState() => _WasteLaunchState();
}

class _WasteLaunchState extends ConsumerState<_WasteLaunch> {
  static const _unit = 'kg';

  MeasurementFrequency get _frequency => widget.frequency;

  /// Período que contém hoje; acompanha a virada do dia.
  MeasurementPeriod get _current =>
      MeasurementPeriod.containing(_frequency, ref.read(todayProvider));
  late MeasurementPeriod _period;
  final _drafts = <String, _Draft>{};
  bool _saving = false;

  Company get company => widget.company;
  bool get _monthly => _frequency == MeasurementFrequency.monthly;

  @override
  void initState() {
    super.initState();
    final current = _current;
    final asked = switch (widget.period) {
      final p? => parseIsoDate(p),
      null => null,
    };
    _period = asked == null
        ? current
        : MeasurementPeriod.containing(_frequency, asked);
    if (_period.compareTo(current) > 0) _period = current;
  }

  @override
  void dispose() {
    _clearDrafts();
    super.dispose();
  }

  void _clearDrafts() {
    for (final d in _drafts.values) {
      d.dispose();
    }
    _drafts.clear();
  }

  _Draft _draft(String id, Measurement? saved) =>
      _drafts.putIfAbsent(id, () => _Draft(saved));

  bool _isDirty(
    List<MeasurementParameter> rows,
    Map<String, Measurement> saved,
  ) => rows.any((p) {
    final draft = _drafts[p.id];
    return draft != null && draft.entry != _savedEntry(saved[p.id]);
  });

  Future<bool> _confirmDiscard() => showConfirmDialog(
    context,
    title: 'Descartar alterações?',
    message: 'O que foi digitado ${periodNoun(_frequency)} não foi salvo.',
    confirmLabel: 'Descartar',
    destructive: true,
  );

  Future<void> _goTo(MeasurementPeriod period, bool dirty) async {
    if (dirty && !await _confirmDiscard()) return;
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _clearDrafts();
      _period = period;
    });
  }

  Future<void> _skip(Iterable<_Draft> drafts, {required bool all}) async {
    final reason = await showSkipReasonSheet(
      context,
      title: all
          ? 'Sem medição ${periodNoun(_frequency)}'
          : 'Sem medição neste tipo',
      description: all
          ? 'O motivo vale para os tipos ainda sem quantidade.'
          : null,
    );
    if (reason == null || !mounted) return;
    setState(() {
      for (final d in drafts) {
        d
          ..skipReason = reason
          ..clearErrors();
      }
    });
  }

  /// Confere os campos na tela; devolve se pode salvar.
  bool _check(_Draft d) {
    d.clearErrors();
    final entry = d.entry;
    if (entry == null || entry.value == null && entry.stored == null) {
      return true;
    }
    String? problem(double? v) => switch (v) {
      null => 'Informe a quantidade',
      final x when !x.isFinite => 'Valor inválido',
      _ => null,
    };
    d
      ..generatedError = problem(entry.value)
      ..storedError = problem(entry.stored);
    return d.generatedError == null && d.storedError == null;
  }

  Future<void> _save(
    List<MeasurementParameter> rows,
    Map<String, Measurement> saved,
  ) async {
    FocusScope.of(context).unfocus();
    final entries = <String, MeasurementEntry?>{};
    var invalid = false;
    for (final p in rows) {
      final draft = _drafts[p.id];
      if (draft == null) continue;
      if (!_check(draft)) {
        invalid = true;
        continue;
      }
      final entry = draft.entry;
      if (entry == _savedEntry(saved[p.id])) continue;
      final before = saved[p.id];
      entries[p.id] = switch (entry) {
        // Preserva a observação que já existia junto de um valor.
        MeasurementEntry(:final value?) => MeasurementEntry(
          value: value,
          stored: entry.stored,
          note: before?.value != null ? before?.note : null,
        ),
        _ => entry,
      };
    }
    if (invalid) {
      setState(() {});
      return;
    }
    if (entries.isEmpty) return;
    final messenger = ScaffoldMessenger.of(context);
    final title = periodSavedLabel(_period);
    setState(() => _saving = true);
    try {
      await ref
          .read(measurementRepositoryProvider)
          .savePeriod(_period, entries, today: ref.read(todayProvider));
      messenger.showSnackBar(SnackBar(content: Text(title)));
    } on FuturePeriodException {
      messenger.showSnackBar(
        const SnackBar(content: Text('Não dá para lançar um período futuro')),
      );
    } on MeasurementValidationException catch (e) {
      setState(() {
        for (final MapEntry(key: id, value: errors) in e.entryErrors.entries) {
          final draft = _drafts[id];
          if (draft == null) continue;
          for (final error in errors) {
            final message = error.type == EntryFieldErrorType.required
                ? 'Informe a quantidade'
                : 'Valor inválido';
            switch (error.field) {
              case EntryField.stored:
                draft.storedError = message;
              case EntryField.value || EntryField.note:
                draft.generatedError = message;
            }
          }
        }
      });
    } on Exception {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Não foi possível salvar. Tente de novo.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final types = ref.watch(wasteTypesProvider(company.id));
    final measurements = ref.watch(wasteMeasurementsProvider(company.id));
    final ofFrequency = types.value
        ?.where((p) => p.frequency == _frequency)
        .toList();
    final all = measurements.value;
    final ready = ofFrequency != null && all != null;
    final saved = ready
        ? savedIn(all, ofFrequency, _period)
        : const <String, Measurement>{};
    final rows = ready
        ? rowsFor(ofFrequency, saved, _period)
        : const <MeasurementParameter>[];
    final dirty = ready && _isDirty(rows, saved);
    final today = ref.watch(todayProvider);
    final isCurrent =
        _period.compareTo(MeasurementPeriod.containing(_frequency, today)) >= 0;

    return PopScope(
      canPop: !dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || !await _confirmDiscard() || !context.mounted) return;
        setState(_clearDrafts);
        context.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: BandTitle(title: 'Resíduos', subtitle: company.displayName),
          actions: [
            IconButton(
              icon: const Icon(Icons.tune),
              tooltip: 'Tipos de resíduo',
              onPressed: () => context.go(AppRoutes.wasteTypes(company.id)),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(
              PeriodNavigator.heightOf(context) + AppSpacing.lg,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: PeriodNavigator(
                title: periodTitle(_period),
                subtitle: periodRange(_period),
                previousTooltip: _monthly ? 'Mês anterior' : 'Semana anterior',
                nextTooltip: _monthly ? 'Próximo mês' : 'Próxima semana',
                onPrevious: () => _goTo(_period.previous, dirty),
                onNext: isCurrent ? null : () => _goTo(_period.next, dirty),
              ),
            ),
          ),
        ),
        body: switch ((types, measurements)) {
          _
              when ready &&
                  rows.isEmpty &&
                  ofFrequency.any((p) => !p.isArchived) =>
            const EmptyState(
              icon: Icons.event_busy_outlined,
              title: 'Nenhum tipo neste período',
              message:
                  'Os tipos de resíduo foram cadastrados depois deste '
                  'período.',
            ),
          _ when ready && rows.isEmpty => EmptyState(
            icon: Icons.recycling,
            title: _monthly
                ? 'Nenhum tipo de resíduo mensal'
                : 'Nenhum tipo de resíduo semanal',
            message:
                'Cadastre os resíduos que a empresa gera, como óleo usado, '
                'papelão ou entulho.',
            actionLabel: 'Cadastrar tipo',
            onAction: () => openWasteTypeSheet(
              context,
              ref,
              company.id,
              frequency: _frequency,
            ),
          ),
          _ when ready => _list(rows, saved, all),
          (AsyncValue(hasError: true), _) ||
          (_, AsyncValue(hasError: true)) => const EmptyState(
            icon: Icons.error_outline,
            title: 'Não foi possível carregar os tipos',
            message: 'Tente abrir a tela de novo.',
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
        bottomNavigationBar: ready && rows.isNotEmpty
            ? AppActionBar(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: dirty && !_saving
                          ? () => _save(rows, saved)
                          : null,
                      child: const Text('Salvar'),
                    ),
                  ),
                ],
              )
            : null,
      ),
    );
  }

  Widget _list(
    List<MeasurementParameter> rows,
    Map<String, Measurement> saved,
    List<Measurement> all,
  ) {
    final byClass = rows.groupListsBy((p) => p.wasteClass ?? WasteClass.classI);
    final empty = [
      for (final p in rows)
        if (_draft(p.id, saved[p.id]) case final d when d.isEmpty) d,
    ];
    return ListView(
      padding: AppSpacing.screen.copyWith(
        top: AppSpacing.lg,
        bottom: AppSpacing.xl,
      ),
      children: [
        for (final c in WasteClass.values)
          if (byClass[c] case final group?) ...[
            SectionCard(
              title: wasteClassTitle(c),
              caption:
                  '${group.where((p) => !_drafts[p.id]!.isEmpty).length} '
                  'de ${group.length}',
              children: [for (final p in group) _row(p, saved, all)],
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        if (empty.isNotEmpty)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.block),
              label: Text('Sem medição ${periodNoun(_frequency)}'),
              onPressed: () => _skip(empty, all: true),
            ),
          ),
      ],
    );
  }

  Widget _row(
    MeasurementParameter p,
    Map<String, Measurement> saved,
    List<Measurement> all,
  ) {
    final d = _draft(p.id, saved[p.id]);
    final unit = p.unit ?? _unit;
    return MeasurementPairInputRow(
      name: p.name,
      previousLabel: previousPairLabel(
        previousMeasurement(all, p.id, _period),
        unit,
      ),
      firstController: d.generated,
      secondController: d.stored,
      firstLabel: 'Gerada',
      secondLabel: 'Armazenada',
      unit: unit,
      firstFieldLabel: 'Gerada de ${p.name}',
      secondFieldLabel: 'Armazenada de ${p.name}',
      firstError: d.generatedError,
      secondError: d.storedError,
      skippedReason: d.skipReason,
      menuLabel: 'Sem medição neste tipo',
      onSkip: () => _skip([d], all: false),
      onUndoSkip: () => setState(() => d.skipReason = null),
      onChanged: (_) => setState(d.clearErrors),
    );
  }
}
