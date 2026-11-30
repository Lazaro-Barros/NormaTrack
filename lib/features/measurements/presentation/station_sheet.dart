import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_multi_choice_field.dart';
import '../../../app/widgets/app_segmented_field.dart';
import '../../../app/widgets/app_text_field.dart';
import '../../../app/widgets/destructive_button.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/treatment_station.dart';
import '../domain/weekdays.dart';
import 'station_labels.dart';

/// Como a sheet da estação fechou: salvou (pelo `onSave`) ou pediu uma ação.
enum StationSheetAction { saved, archive, unarchive, delete }

/// O que a sheet envia para gravar.
typedef StationData = ({
  MeasurementContext context,
  String name,
  MeasurementFrequency frequency,
  Weekdays weekdays,
});

/// Mensagens de erro por campo devolvidas pelo `onSave`.
typedef StationSheetErrors = ({
  String? name,
  String? frequency,
  String? weekdays,
});

/// Cadastra ([current] nulo) ou edita uma estação: tipo (fixo na edição),
/// nome, frequência (ETE) ou dias de medição (ETA). [onSave] grava e devolve
/// os erros (a sheet fica aberta) ou `null` (fecha com
/// [StationSheetAction.saved]). Com [frequencyLocked], a frequência não muda
/// (já há lançamentos). Desativar, reativar e excluir fecham a sheet e quem
/// chamou executa.
Future<StationSheetAction?> showStationSheet(
  BuildContext context, {
  TreatmentStation? current,
  bool frequencyLocked = false,
  required Future<StationSheetErrors?> Function(StationData data) onSave,
}) => showModalBottomSheet<StationSheetAction>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (context) => _StationSheet(
    current: current,
    frequencyLocked: frequencyLocked,
    onSave: onSave,
  ),
);

/// Explicação do tipo, abaixo do segmentado; no cadastro diz o que já vem
/// pronto.
String _typeHelp(MeasurementContext? type, {required bool creating}) {
  final (what, defaults) = switch (type) {
    MeasurementContext.effluent => (
      'Tratamento de efluentes.',
      ' Já vem com pH (6 a 8) e Vazão.',
    ),
    MeasurementContext.water => (
      'Tratamento de água.',
      ' Já vem com pH, Cloro e Turbidez.',
    ),
    _ => ('ETE trata o que sai da fábrica; ETA, a água que entra.', ''),
  };
  return creating ? '$what$defaults' : what;
}

class _StationSheet extends StatefulWidget {
  const _StationSheet({
    required this.current,
    required this.frequencyLocked,
    required this.onSave,
  });

  final TreatmentStation? current;
  final bool frequencyLocked;
  final Future<StationSheetErrors?> Function(StationData data) onSave;

  @override
  State<_StationSheet> createState() => _StationSheetState();
}

class _StationSheetState extends State<_StationSheet> {
  late final _name = TextEditingController(text: widget.current?.name);
  late MeasurementContext? _type = widget.current?.context;
  // TODO(RF-AMB-07): ETE nova semanal e ETA nova todos os dias (suposição,
  // C30).
  late MeasurementFrequency _frequency = switch (widget.current) {
    TreatmentStation(context: MeasurementContext.effluent, :final frequency) =>
      frequency,
    _ => MeasurementFrequency.weekly,
  };
  late Set<int> _days = switch (widget.current) {
    TreatmentStation(context: MeasurementContext.water, :final weekdays) =>
      weekdays.days.toSet(),
    _ => Weekdays.all.days.toSet(),
  };
  String? _typeError;
  String? _nameError;
  String? _frequencyError;
  String? _daysError;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final type = _type;
    final daily = type == MeasurementContext.water;
    setState(() {
      _typeError = type == null ? 'Escolha o tipo' : null;
      _nameError = _name.text.trim().isEmpty ? 'Informe o nome' : null;
      _frequencyError = null;
      _daysError = daily && _days.isEmpty ? 'Marque pelo menos um dia' : null;
    });
    if (type == null || _nameError != null || _daysError != null) return;
    setState(() => _saving = true);
    final errors = await widget.onSave((
      context: type,
      name: _name.text,
      frequency: daily ? MeasurementFrequency.daily : _frequency,
      weekdays: daily ? Weekdays(_days) : Weekdays.none,
    ));
    if (!mounted) return;
    if (errors == null) {
      Navigator.of(context).pop(StationSheetAction.saved);
    } else {
      setState(() {
        _saving = false;
        _nameError = errors.name;
        _frequencyError = errors.frequency;
        _daysError = errors.weekdays;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final current = widget.current;
    final creating = current == null;
    final type = _type;
    void close(StationSheetAction action) => Navigator.of(context).pop(action);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            creating ? 'Nova estação' : 'Editar estação',
            style: text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSegmentedField<MeasurementContext>(
            label: 'Tipo',
            required: true,
            segments: {
              for (final c in MeasurementContext.values) c: ?c.stationLabel,
            },
            selected: type,
            onChanged: creating
                ? (c) => setState(() {
                    _type = c;
                    _typeError = null;
                    _daysError = null;
                  })
                : null,
            errorText: _typeError,
            helperText: _typeHelp(type, creating: creating),
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Nome',
            required: true,
            controller: _name,
            hint: type == MeasurementContext.water
                ? 'Ex.: SAAE de Jucás'
                : 'Ex.: ETE principal',
            textCapitalization: TextCapitalization.sentences,
            errorText: _nameError,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          if (type == MeasurementContext.effluent) ...[
            const SizedBox(height: AppSpacing.md),
            AppSegmentedField<MeasurementFrequency>(
              label: 'Frequência',
              segments: {
                for (final f in MeasurementContext.effluent.frequencies)
                  f: f.label,
              },
              selected: _frequency,
              onChanged: widget.frequencyLocked
                  ? null
                  : (f) => setState(() => _frequency = f),
              errorText: _frequencyError,
              helperText: widget.frequencyLocked
                  ? 'Não dá para mudar: já há lançamentos.'
                  : null,
            ),
          ],
          if (type == MeasurementContext.water) ...[
            const SizedBox(height: AppSpacing.md),
            AppMultiChoiceField<int>(
              label: 'Dias de medição',
              required: true,
              options: weekdayShortLabels,
              semanticLabels: weekdayLongLabels,
              selected: _days,
              onChanged: (days) => setState(() {
                _days = days;
                _daysError = null;
              }),
              errorText: _daysError,
              helperText: creating
                  ? 'Nos dias não marcados o app não cobra lançamento.'
                  : 'A mudança vale a partir de hoje.',
            ),
          ],
          if (current != null) ...[
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => close(
                      current.isArchived
                          ? StationSheetAction.unarchive
                          : StationSheetAction.archive,
                    ),
                    child: Text(current.isArchived ? 'Reativar' : 'Desativar'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: DestructiveButton(
                    label: 'Excluir',
                    onPressed: () => close(StationSheetAction.delete),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}
