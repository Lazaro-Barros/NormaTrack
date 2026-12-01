import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'field_parts.dart';

/// Escolha única entre poucas opções num formulário, com o layout do
/// `AppTextField`: rótulo acima (obrigatório com `*`), `SegmentedButton` do
/// tema ocupando a largura, ajuda e erro com ícone abaixo. [selected] nulo =
/// nada escolhido ainda. [onChanged] nulo desabilita. Quando um rótulo não
/// cabe no segmento (fonte grande), os segmentos ficam um embaixo do outro,
/// em vez de quebrar a palavra.
class AppSegmentedField<T> extends StatelessWidget {
  const AppSegmentedField({
    super.key,
    required this.label,
    this.required = false,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.helperText,
    this.errorText,
  });

  final String label;
  final bool required;

  /// Valor → rótulo do segmento, na ordem de exibição.
  final Map<T, String> segments;
  final T? selected;
  final ValueChanged<T>? onChanged;
  final String? helperText;
  final String? errorText;

  /// Se o rótulo mais largo cabe numa linha com os segmentos lado a lado.
  bool _fitsInRow(BuildContext context, double width) {
    final style = Theme.of(context).textTheme.labelMedium;
    final scaler = MediaQuery.textScalerOf(context);
    final segment = width / segments.length - 2 * AppSpacing.md;
    return segments.values.every((label) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textScaler: scaler,
        textDirection: Directionality.of(context),
        maxLines: 1,
      )..layout();
      final fits = painter.width <= segment;
      painter.dispose();
      return fits;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final helperText = this.helperText;
    final selected = this.selected;
    final onChanged = this.onChanged;
    return Semantics(
      label: label,
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: FieldParts.label(context, label, required)),
          const SizedBox(height: AppSpacing.xs),
          LayoutBuilder(
            builder: (context, constraints) {
              final stacked = !_fitsInRow(context, constraints.maxWidth);
              return SegmentedButton<T>(
                direction: stacked ? Axis.vertical : Axis.horizontal,
                segments: [
                  for (final MapEntry(key: value, value: text)
                      in segments.entries)
                    ButtonSegment(value: value, label: Text(text)),
                ],
                selected: {?selected},
                emptySelectionAllowed: true,
                showSelectedIcon: false,
                style: ButtonStyle(
                  // A pílula do tema deforma um bloco alto: cantos de campo.
                  shape: stacked
                      ? WidgetStatePropertyAll(
                          RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
                        )
                      : null,
                  // Desabilitado, o tema apaga tudo igual; o escolhido
                  // continua marcado (cor suave) para mostrar o valor que não
                  // muda.
                  backgroundColor: onChanged != null
                      ? null
                      : WidgetStateProperty.resolveWith(
                          (states) => states.contains(WidgetState.selected)
                              ? theme.colorScheme.primaryContainer
                              : null,
                        ),
                  foregroundColor: onChanged != null
                      ? null
                      : WidgetStateProperty.resolveWith(
                          (states) => states.contains(WidgetState.selected)
                              ? theme.colorScheme.primary
                              : null,
                        ),
                ),
                onSelectionChanged: onChanged == null
                    ? null
                    : (values) {
                        if (values.isNotEmpty) onChanged(values.single);
                      },
              );
            },
          ),
          if (errorText != null) ...[
            const SizedBox(height: AppSpacing.xs),
            FieldParts.error(context, errorText)!,
          ],
          if (helperText != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              helperText,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
