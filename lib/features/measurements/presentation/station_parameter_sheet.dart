import 'package:flutter/material.dart';

import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_text_field.dart';
import '../../../app/widgets/destructive_button.dart';
import '../domain/measurement_parameter.dart';
import 'station_labels.dart';

/// Como a sheet do parâmetro fechou: salvou (pelo `onSave`) ou pediu uma
/// ação.
enum StationParameterSheetAction { saved, archive, unarchive, delete }

/// O que a sheet envia para gravar.
typedef StationParameterData = ({
  String name,
  String unit,
  double? limitMin,
  double? limitMax,
});

/// Mensagens de erro por campo devolvidas pelo `onSave`.
typedef StationParameterErrors = ({String? name, String? limitMax});

/// Cadastra ([current] nulo) ou edita um parâmetro de estação (ou produto
/// químico): nome, unidade e faixa. [onSave] grava e devolve os erros (a sheet
/// fica aberta) ou `null` (fecha com [StationParameterSheetAction.saved]).
/// Desativar, reativar e excluir fecham a sheet e quem chamou executa.
Future<StationParameterSheetAction?> showStationParameterSheet(
  BuildContext context, {
  MeasurementParameter? current,
  required Future<StationParameterErrors?> Function(StationParameterData data)
  onSave,
}) => showModalBottomSheet<StationParameterSheetAction>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (context) =>
      _StationParameterSheet(current: current, onSave: onSave),
);

class _StationParameterSheet extends StatefulWidget {
  const _StationParameterSheet({required this.current, required this.onSave});

  final MeasurementParameter? current;
  final Future<StationParameterErrors?> Function(StationParameterData data)
  onSave;

  @override
  State<_StationParameterSheet> createState() => _StationParameterSheetState();
}

class _StationParameterSheetState extends State<_StationParameterSheet> {
  static String _text(double? v) => v == null ? '' : formatMeasure(v);

  late final _name = TextEditingController(text: widget.current?.name);
  late final _unit = TextEditingController(text: widget.current?.unit);
  late final _min = TextEditingController(
    text: _text(widget.current?.limitMin),
  );
  late final _max = TextEditingController(
    text: _text(widget.current?.limitMax),
  );
  String? _nameError;
  String? _maxError;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _unit, _min, _max]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _nameError = _name.text.trim().isEmpty ? 'Informe o nome' : null;
      _maxError = null;
    });
    if (_nameError != null) return;
    setState(() => _saving = true);
    final errors = await widget.onSave((
      name: _name.text,
      unit: _unit.text,
      limitMin: parseDecimal(_min.text),
      limitMax: parseDecimal(_max.text),
    ));
    if (!mounted) return;
    if (errors == null) {
      Navigator.of(context).pop(StationParameterSheetAction.saved);
    } else {
      setState(() {
        _saving = false;
        _nameError = errors.name;
        _maxError = errors.limitMax;
      });
    }
  }

  Widget _limit(
    String label,
    TextEditingController controller, {
    String? error,
    String? helper,
  }) => AppTextField(
    label: label,
    controller: controller,
    tabular: true,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    inputFormatters: [DecimalInputFormatter(decimals: 2, maxIntegerDigits: 6)],
    errorText: error,
    helperText: helper,
    onChanged: (_) {
      if (_maxError != null) setState(() => _maxError = null);
    },
  );

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final current = widget.current;
    void close(StationParameterSheetAction action) =>
        Navigator.of(context).pop(action);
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
            current == null ? 'Novo parâmetro' : 'Editar parâmetro',
            style: text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            label: 'Nome',
            required: true,
            controller: _name,
            hint: 'Ex.: Cal',
            textCapitalization: TextCapitalization.sentences,
            errorText: _nameError,
            helperText: 'Para produto químico, use o nome do produto.',
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: 'Unidade',
            controller: _unit,
            hint: 'Ex.: kg, L, mg/L',
          ),
          const SizedBox(height: AppSpacing.md),
          _limit('Limite mínimo', _min),
          const SizedBox(height: AppSpacing.md),
          _limit(
            'Limite máximo',
            _max,
            error: _maxError,
            helper: 'Opcional. Fora da faixa, o lançamento mostra um aviso.',
          ),
          if (current != null) ...[
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => close(
                      current.isArchived
                          ? StationParameterSheetAction.unarchive
                          : StationParameterSheetAction.archive,
                    ),
                    child: Text(current.isArchived ? 'Reativar' : 'Desativar'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: DestructiveButton(
                    label: 'Excluir',
                    onPressed: () => close(StationParameterSheetAction.delete),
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
