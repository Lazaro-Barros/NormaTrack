import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_segmented_field.dart';
import '../../../app/widgets/app_text_field.dart';
import '../../../app/widgets/destructive_button.dart';
import '../domain/measurement_context.dart';
import '../domain/measurement_frequency.dart';
import '../domain/measurement_parameter.dart';
import '../domain/waste_class.dart';

/// Como a sheet do tipo fechou: salvou (pelo `onSave`) ou pediu uma ação.
enum WasteTypeSheetAction { saved, archive, unarchive, delete }

/// O que a sheet envia para gravar.
typedef WasteTypeData = ({
  String name,
  WasteClass wasteClass,
  MeasurementFrequency frequency,
});

/// Cadastra ([current] nulo) ou edita um tipo de resíduo: nome, classe e
/// frequência. [onSave] grava e devolve a mensagem de erro do nome (a sheet
/// fica aberta) ou `null` (fecha com [WasteTypeSheetAction.saved]). Com
/// [frequencyLocked], a frequência não muda (já há lançamentos). Desativar,
/// reativar e excluir fecham a sheet e quem chamou executa.
Future<WasteTypeSheetAction?> showWasteTypeSheet(
  BuildContext context, {
  MeasurementParameter? current,
  MeasurementFrequency initialFrequency = MeasurementFrequency.weekly,
  bool frequencyLocked = false,
  required Future<String?> Function(WasteTypeData data) onSave,
}) => showModalBottomSheet<WasteTypeSheetAction>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (context) => _WasteTypeSheet(
    current: current,
    initialFrequency: initialFrequency,
    frequencyLocked: frequencyLocked,
    onSave: onSave,
  ),
);

/// Explicação de cada classe, abaixo do segmentado (C7, ABNT NBR 10004).
String _classHelp(WasteClass? c) => switch (c) {
  null => 'Classe I são os perigosos; II-A e II-B, os não perigosos.',
  WasteClass.classI =>
    'Perigosos: óleo usado, solvente, borra de tinta, estopa suja de óleo.',
  WasteClass.classIIA =>
    'Não perigosos, não inertes: se decompõem ou se dissolvem, como papel, '
        'papelão, madeira e restos de comida.',
  WasteClass.classIIB =>
    'Não perigosos, inertes: não mudam com o tempo, como entulho, vidro e '
        'metal.',
};

class _WasteTypeSheet extends StatefulWidget {
  const _WasteTypeSheet({
    required this.current,
    required this.initialFrequency,
    required this.frequencyLocked,
    required this.onSave,
  });

  final MeasurementParameter? current;
  final MeasurementFrequency initialFrequency;
  final bool frequencyLocked;
  final Future<String?> Function(WasteTypeData data) onSave;

  @override
  State<_WasteTypeSheet> createState() => _WasteTypeSheetState();
}

class _WasteTypeSheetState extends State<_WasteTypeSheet> {
  late final _name = TextEditingController(text: widget.current?.name);
  late WasteClass? _class = widget.current?.wasteClass;
  late MeasurementFrequency _frequency =
      widget.current?.frequency ?? widget.initialFrequency;
  String? _nameError;
  String? _classError;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final wasteClass = _class;
    setState(() {
      _nameError = _name.text.trim().isEmpty ? 'Informe o nome' : null;
      _classError = wasteClass == null ? 'Escolha a classe' : null;
    });
    if (_nameError != null || wasteClass == null) return;
    setState(() => _saving = true);
    final error = await widget.onSave((
      name: _name.text,
      wasteClass: wasteClass,
      frequency: _frequency,
    ));
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(WasteTypeSheetAction.saved);
    } else {
      setState(() {
        _saving = false;
        _nameError = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final current = widget.current;
    void close(WasteTypeSheetAction action) =>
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
            current == null ? 'Novo tipo' : 'Editar tipo',
            style: text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            label: 'Nome',
            required: true,
            controller: _name,
            hint: 'Ex.: Óleo usado',
            textCapitalization: TextCapitalization.sentences,
            errorText: _nameError,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: AppSpacing.md),
          AppSegmentedField<WasteClass>(
            label: 'Classe',
            required: true,
            segments: {
              for (final c in WasteClass.values)
                c: c.label.replaceFirst('Classe ', ''),
            },
            selected: _class,
            onChanged: (c) => setState(() {
              _class = c;
              _classError = null;
            }),
            errorText: _classError,
            helperText: _classHelp(_class),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSegmentedField<MeasurementFrequency>(
            label: 'Frequência',
            segments: {
              for (final f in MeasurementContext.waste.frequencies) f: f.label,
            },
            selected: _frequency,
            onChanged: widget.frequencyLocked
                ? null
                : (f) => setState(() => _frequency = f),
            helperText: widget.frequencyLocked
                ? 'Não dá para mudar: já há lançamentos.'
                : null,
          ),
          if (current != null) ...[
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => close(
                      current.isArchived
                          ? WasteTypeSheetAction.unarchive
                          : WasteTypeSheetAction.archive,
                    ),
                    child: Text(current.isArchived ? 'Reativar' : 'Desativar'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: DestructiveButton(
                    label: 'Excluir',
                    onPressed: () => close(WasteTypeSheetAction.delete),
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
