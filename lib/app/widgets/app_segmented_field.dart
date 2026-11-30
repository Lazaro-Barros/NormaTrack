import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'field_parts.dart';

/// Escolha única entre poucas opções num formulário, com o layout do
/// `AppTextField`: rótulo acima (obrigatório com `*`), `SegmentedButton` do
/// tema ocupando a largura, ajuda e erro com ícone abaixo. [selected] nulo =
/// nada escolhido ainda. [onChanged] nulo desabilita.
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
          SegmentedButton<T>(
            segments: [
              for (final MapEntry(key: value, value: text) in segments.entries)
                ButtonSegment(value: value, label: Text(text)),
            ],
            selected: {?selected},
            emptySelectionAllowed: true,
            showSelectedIcon: false,
            // Desabilitado, o tema apaga tudo igual; o escolhido continua
            // marcado (cor suave) para mostrar o valor que não muda.
            style: onChanged == null
                ? ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? theme.colorScheme.primaryContainer
                          : null,
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? theme.colorScheme.primary
                          : null,
                    ),
                  )
                : null,
            onSelectionChanged: onChanged == null
                ? null
                : (values) {
                    if (values.isNotEmpty) onChanged(values.single);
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
