import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';

import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/measurement_input_row.dart';
import '../../../app/widgets/period_navigator.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../../core/utils/date_format.dart';
import '../../companies/domain/company.dart';
import '../data/local_measurement_repository.dart';
import '../domain/measurement.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/measurement_period.dart';
import '../domain/measurement_repository.dart';
import '../domain/measurement_validation.dart';
import 'launch_rows.dart';
import 'measurement_labels.dart';
import 'skip_reason_sheet.dart';

/// O que muda entre as telas de lançamento de um valor por linha (ruídos e
/// estações de ETE/ETA).
class LaunchSpec {
  const LaunchSpec({
    required this.title,
    required this.subtitle,
    required this.frequency,
    required this.parameters,
    required this.measurements,
    required this.decimals,
    required this.maxIntegerDigits,
    this.fieldWidth = MeasurementInputRow.defaultFieldWidth,
    required this.format,
    required this.fallbackUnit,
    required this.sectionTitle,
    required this.itemNoun,
    required this.itemPlural,
    required this.fieldLabel,
    required this.actions,
    required this.empty,
    required this.loadError,
    this.banner,
    this.periodSubtitle = periodRange,
  });

  final String title;
  final String subtitle;
  final MeasurementFrequency frequency;
  final ProviderListenable<AsyncValue<List<MeasurementParameter>>> parameters;
  final ProviderListenable<AsyncValue<List<Measurement>>> measurements;

  /// Casas e dígitos inteiros do campo, e formatador do valor (rascunho,
  /// "Anterior" e limites).
  final int decimals;
  final int maxIntegerDigits;

  /// Largura do campo (cabe "123456,78 m³/dia" nas estações).
  final double fieldWidth;
  final String Function(double) format;

  /// Unidade quando o parâmetro não tem.
  final String fallbackUnit;

  /// "Pontos de medição", "ponto" / "pontos", "Valor no ponto 1".
  final String sectionTitle;
  final String itemNoun;
  final String itemPlural;
  final String Function(int index, MeasurementParameter p) fieldLabel;

  /// Ações da faixa (ex.: ir para o cadastro).
  final List<Widget> Function(BuildContext context, WidgetRef ref) actions;

  /// Corpo quando não há linhas no período; [hasActive] = a lista tem ao
  /// menos um parâmetro ativo (então o período é que não os tem).
  final Widget Function(BuildContext context, WidgetRef ref, bool hasActive)
  empty;
  final String loadError;

  /// Aviso no alto do período (ex.: dia sem medição prevista).
  final Widget? Function(MeasurementPeriod period)? banner;
  final String Function(MeasurementPeriod period) periodSubtitle;
}

/// Lançamento periódico de um valor por parâmetro (RF-AMB-02, RF-AMB-07):
/// campo por linha, valor anterior, aviso de limite, "sem medição" e
/// navegação entre períodos.
class SingleValueLaunch extends ConsumerStatefulWidget {
  const SingleValueLaunch({
    super.key,
    required this.company,
    required this.spec,
    this.period,
  });

  final Company company;
  final LaunchSpec spec;

  /// `AAAA-MM-DD` de um dia do período a abrir.
  final String? period;

  @override
  ConsumerState<SingleValueLaunch> createState() => _SingleValueLaunchState();
}

/// O que está digitado para um ponto na semana exibida.
class _Draft {
  _Draft(Measurement? saved, String Function(double) format)
    : controller = TextEditingController(
        text: switch (saved?.value) {
          final v? => format(v),
          null => '',
        },
      ),
      skipReason = saved != null && saved.value == null ? saved.note : null;

  final TextEditingController controller;
  String? skipReason;
  String? error;

  bool get isEmpty => skipReason == null && controller.text.trim().isEmpty;

  /// `null` = vazio; texto que não é número fica com valor `NaN`.
  MeasurementEntry? get entry {
    final skip = skipReason;
    if (skip != null) return MeasurementEntry(note: skip);
    if (controller.text.trim().isEmpty) return null;
    return MeasurementEntry(value: parseDecimal(controller.text) ?? double.nan);
  }
}

/// O que está salvo, no formato comparável com [_Draft.entry] (a observação
/// junto de um valor não aparece na tela e é preservada ao salvar).
MeasurementEntry? _savedEntry(Measurement? m) => switch (m) {
  null => null,
  Measurement(:final value?) => MeasurementEntry(value: value),
  Measurement(:final note) => MeasurementEntry(note: note),
};

class _SingleValueLaunchState extends ConsumerState<SingleValueLaunch> {
  LaunchSpec get spec => widget.spec;
  MeasurementFrequency get _frequency => spec.frequency;

  /// Semana que contém hoje; acompanha a virada do dia.
  MeasurementPeriod get _current =>
      MeasurementPeriod.containing(_frequency, ref.read(todayProvider));
  late MeasurementPeriod _period;
  final _drafts = <String, _Draft>{};
  bool _saving = false;

  Company get company => widget.company;

  @override
  void initState() {
    super.initState();
    final current = _current;
    final asked = switch (widget.period) {
      final w? => parseIsoDate(w),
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
      d.controller.dispose();
    }
    _drafts.clear();
  }

  _Draft _draft(String id, Measurement? saved) =>
      _drafts.putIfAbsent(id, () => _Draft(saved, spec.format));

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

  Future<void> _skip(Iterable<_Draft> drafts, {required bool week}) async {
    final reason = await showSkipReasonSheet(
      context,
      title: week
          ? 'Sem medição ${periodNoun(_frequency)}'
          : 'Sem medição ${_itemDemonstrative(spec.itemNoun)}',
      description: week
          ? 'O motivo vale para os ${spec.itemPlural} ainda sem valor.'
          : null,
    );
    if (reason == null || !mounted) return;
    setState(() {
      for (final d in drafts) {
        d
          ..skipReason = reason
          ..error = null;
      }
    });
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
      final entry = draft.entry;
      draft.error = null;
      if (entry?.value case final v? when !v.isFinite) {
        draft.error = 'Valor inválido';
        invalid = true;
        continue;
      }
      if (entry == _savedEntry(saved[p.id])) continue;
      final before = saved[p.id];
      entries[p.id] = switch (entry) {
        // Preserva a observação que já existia junto de um valor.
        MeasurementEntry(:final value?) => MeasurementEntry(
          value: value,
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
        SnackBar(
          content: Text('Não dá para lançar ${_futureNoun(_frequency)}'),
        ),
      );
    } on MeasurementValidationException catch (e) {
      setState(() {
        for (final MapEntry(key: id, value: errors) in e.entryErrors.entries) {
          _drafts[id]?.error = errors.any((x) => x.field == EntryField.note)
              ? 'Informe o motivo'
              : 'Valor inválido';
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
    final points = ref.watch(spec.parameters);
    final measurements = ref.watch(spec.measurements);
    final pointList = points.value;
    final all = measurements.value;
    final ready = pointList != null && all != null;
    final saved = ready
        ? savedIn(all, pointList, _period)
        : const <String, Measurement>{};
    final rows = ready
        ? rowsFor(pointList, saved, _period)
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
          title: BandTitle(title: spec.title, subtitle: spec.subtitle),
          actions: spec.actions(context, ref),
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
                subtitle: spec.periodSubtitle(_period),
                previousTooltip: _tooltips(_frequency).$1,
                nextTooltip: _tooltips(_frequency).$2,
                onPrevious: () => _goTo(_period.previous, dirty),
                onNext: isCurrent ? null : () => _goTo(_period.next, dirty),
              ),
            ),
          ),
        ),
        body: switch ((points, measurements)) {
          _ when ready && rows.isEmpty => spec.empty(
            context,
            ref,
            pointList.any((p) => !p.isArchived),
          ),
          _ when ready => _list(rows, saved, all),
          (AsyncValue(hasError: true), _) ||
          (_, AsyncValue(hasError: true)) => EmptyState(
            icon: Icons.error_outline,
            title: spec.loadError,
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
    final drafts = [for (final p in rows) _draft(p.id, saved[p.id])];
    final filled = drafts.where((d) => !d.isEmpty).length;
    final empty = [
      for (final d in drafts)
        if (d.isEmpty) d,
    ];
    return ListView(
      padding: AppSpacing.screen.copyWith(
        top: AppSpacing.lg,
        bottom: AppSpacing.xl,
      ),
      children: [
        if (spec.banner?.call(_period) case final banner?) ...[
          banner,
          const SizedBox(height: AppSpacing.md),
        ],
        SectionCard(
          title: spec.sectionTitle,
          caption: '$filled de ${rows.length}',
          children: [
            for (final (i, p) in rows.indexed)
              MeasurementInputRow(
                number: i + 1,
                name: p.name,
                previousLabel: previousLabel(
                  previousMeasurement(all, p.id, _period),
                  format: spec.format,
                ),
                controller: drafts[i].controller,
                unit: p.unit ?? spec.fallbackUnit,
                fieldLabel: spec.fieldLabel(i, p),
                decimals: spec.decimals,
                maxIntegerDigits: spec.maxIntegerDigits,
                fieldWidth: spec.fieldWidth,
                errorText: drafts[i].error,
                limitLabel: limitLabel(
                  p,
                  parseDecimal(drafts[i].controller.text),
                  format: spec.format,
                ),
                skippedReason: drafts[i].skipReason,
                menuLabel: 'Sem medição ${_itemDemonstrative(spec.itemNoun)}',
                onSkip: () => _skip([drafts[i]], week: false),
                onUndoSkip: () => setState(() => drafts[i].skipReason = null),
                onChanged: (_) => setState(() => drafts[i].error = null),
              ),
          ],
        ),
        if (empty.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.block),
              label: Text('Sem medição ${periodNoun(_frequency)}'),
              onPressed: () => _skip(empty, week: true),
            ),
          ),
        ],
      ],
    );
  }
}

/// "neste ponto", "neste parâmetro".
String _itemDemonstrative(String noun) => 'neste $noun';

/// Anterior e próximo do navegador de período.
(String, String) _tooltips(MeasurementFrequency f) => switch (f) {
  MeasurementFrequency.weekly => ('Semana anterior', 'Próxima semana'),
  MeasurementFrequency.biweekly => ('Quinzena anterior', 'Próxima quinzena'),
  MeasurementFrequency.monthly => ('Mês anterior', 'Próximo mês'),
  MeasurementFrequency.daily => ('Dia anterior', 'Próximo dia'),
};

/// "uma semana futura", "um dia futuro".
String _futureNoun(MeasurementFrequency f) => switch (f) {
  MeasurementFrequency.weekly => 'uma semana futura',
  MeasurementFrequency.biweekly => 'uma quinzena futura',
  MeasurementFrequency.monthly => 'um mês futuro',
  MeasurementFrequency.daily => 'um dia futuro',
};
