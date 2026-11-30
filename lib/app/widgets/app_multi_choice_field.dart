import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'field_parts.dart';

/// Escolha de várias opções num formulário ou sheet, com o layout do
/// `AppTextField`: rótulo acima (obrigatório com `*`), um `FilterChip` do
/// tema por opção, quebrando linha, erro com ícone e ajuda abaixo.
/// [onChanged] nulo desabilita. Para escolha única, use `AppSegmentedField`.
class AppMultiChoiceField<T> extends StatelessWidget {
  const AppMultiChoiceField({
    super.key,
    required this.label,
    this.required = false,
    required this.options,
    this.semanticLabels,
    required this.selected,
    required this.onChanged,
    this.helperText,
    this.errorText,
  });

  final String label;
  final bool required;

  /// Valor → rótulo da opção, na ordem de exibição.
  final Map<T, String> options;

  /// Rótulo lido pelo leitor de tela quando o visível é abreviado ("Seg" →
  /// "segunda-feira").
  final Map<T, String>? semanticLabels;
  final Set<T> selected;

  /// Recebe o conjunto novo a cada toque.
  final ValueChanged<Set<T>>? onChanged;
  final String? helperText;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final helperText = this.helperText;
    final onChanged = this.onChanged;
    final enabled = onChanged != null;
    // Desabilitado, o escolhido continua marcado (cor suave), como no
    // `AppSegmentedField`.
    final selectedText = enabled ? colors.onPrimary : colors.primary;
    Widget chip(T value, String text) {
      final on = selected.contains(value);
      return FilterChip(
        label: Text(text, semanticsLabel: semanticLabels?[value]),
        selected: on,
        onSelected: onChanged == null
            ? null
            : (add) => onChanged({
                ...selected.where((v) => v != value),
                if (add) value,
              }),
        color: WidgetStateProperty.resolveWith((states) {
          if (!states.contains(WidgetState.selected)) {
            return colors.surfaceContainerLowest;
          }
          return enabled ? colors.primary : colors.primaryContainer;
        }),
        checkmarkColor: selectedText,
        // O `chipTheme.labelStyle` não muda com a seleção: a cor vai aqui.
        labelStyle: theme.textTheme.labelMedium?.copyWith(
          color: on ? selectedText : colors.onSurface,
        ),
      );
    }

    return Semantics(
      label: label,
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: FieldParts.label(context, label, required)),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final MapEntry(:key, :value) in options.entries)
                chip(key, value),
            ],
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
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
