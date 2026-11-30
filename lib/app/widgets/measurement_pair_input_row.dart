import 'package:flutter/material.dart';

import '../formatters/decimal_input_formatter.dart';
import '../theme/app_theme.dart';
import 'field_error_text.dart';
import 'measurement_input_row.dart';

/// Linha de lançamento com dois valores dentro de um card (ex.: resíduo
/// gerado e armazenado): nome, valor anterior e menu "sem medição" em cima;
/// abaixo, dois campos decimais lado a lado com rótulo e unidade. Com
/// [skippedReason], mostra "Sem medição: motivo" abaixo do nome, esconde os
/// campos e troca o menu por "Desfazer". Acima de
/// [MeasurementInputRow.stackedTextScale] de fonte, os campos ficam um
/// embaixo do outro.
class MeasurementPairInputRow extends StatelessWidget {
  const MeasurementPairInputRow({
    super.key,
    required this.name,
    this.previousLabel,
    required this.firstController,
    required this.secondController,
    required this.firstLabel,
    required this.secondLabel,
    required this.unit,
    required this.firstFieldLabel,
    required this.secondFieldLabel,
    this.firstError,
    this.secondError,
    this.skippedReason,
    required this.menuLabel,
    required this.onSkip,
    required this.onUndoSkip,
    this.onChanged,
    this.decimals = 1,
  });

  final String name;
  final String? previousLabel;
  final TextEditingController firstController;
  final TextEditingController secondController;

  /// Rótulo visível acima de cada campo (ex.: "Gerada").
  final String firstLabel;
  final String secondLabel;
  final String unit;

  /// Rótulo acessível de cada campo (ex.: "Gerada de Óleo usado").
  final String firstFieldLabel;
  final String secondFieldLabel;
  final String? firstError;
  final String? secondError;
  final String? skippedReason;
  final String menuLabel;
  final VoidCallback onSkip;
  final VoidCallback onUndoSkip;
  final ValueChanged<String>? onChanged;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    final skippedReason = this.skippedReason;
    final sub = skippedReason != null
        ? 'Sem medição: $skippedReason'
        : previousLabel;
    final stacked =
        MediaQuery.textScalerOf(context).scale(16) >
        16 * MeasurementInputRow.stackedTextScale;

    Widget field({
      required String label,
      required String semantics,
      required TextEditingController controller,
      required String? error,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Text(
            label,
            style: text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Semantics(
          label: semantics,
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [DecimalInputFormatter(decimals: decimals)],
            textAlign: TextAlign.end,
            style: AppTypography.tabular(text.labelLarge),
            decoration: InputDecoration(
              hintText: decimals > 0 ? '0,${'0' * decimals}' : '0',
              suffix: Padding(
                padding: const EdgeInsets.only(left: AppSpacing.xs),
                child: Text(
                  unit,
                  style: text.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              // Borda de erro sem texto: a mensagem vai abaixo, com ícone.
              error: error == null ? null : const SizedBox.shrink(),
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: AppSpacing.xs),
          FieldErrorText(error),
        ],
      ],
    );

    final first = field(
      label: firstLabel,
      semantics: firstFieldLabel,
      controller: firstController,
      error: firstError,
    );
    final second = field(
      label: secondLabel,
      semantics: secondFieldLabel,
      controller: secondController,
      error: secondError,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: text.labelLarge),
                    if (sub != null)
                      Text(
                        sub,
                        style: AppTypography.tabular(text.bodySmall)
                            .copyWith(color: colors.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (skippedReason != null)
                TextButton(onPressed: onUndoSkip, child: const Text('Desfazer'))
              else
                // `onSelected` roda depois de o menu fechar: quem abre uma
                // sheet em [onSkip] não a vê fechada junto com o menu.
                PopupMenuButton<int>(
                  tooltip: 'Mais opções',
                  icon: Icon(Icons.more_vert, color: colors.onSurfaceVariant),
                  onSelected: (_) => onSkip(),
                  itemBuilder: (context) => [
                    PopupMenuItem(value: 0, child: Text(menuLabel)),
                  ],
                ),
            ],
          ),
          if (skippedReason == null)
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.xs,
                right: AppSpacing.md,
              ),
              child: stacked
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        first,
                        const SizedBox(height: AppSpacing.md),
                        second,
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: first),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(child: second),
                      ],
                    ),
            ),
        ],
      ),
    );
  }
}
