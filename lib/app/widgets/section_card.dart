import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Seção de uma tela: título (e legenda) acima de um card com os itens
/// separados por divisória.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    this.caption,
    this.description,
    required this.children,
  });

  final String title;
  final String? caption;
  final String? description;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final caption = this.caption;
    final description = this.description;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (caption == null)
                Text(title, style: text.titleMedium)
              else
                // Título e legenda na mesma linha quando cabem; senão a
                // legenda desce e o título longo quebra linha (sem estourar).
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.end,
                    spacing: AppSpacing.sm,
                    children: [
                      Text(title, style: text.titleMedium),
                      Text(
                        caption,
                        style: AppTypography.tabular(text.bodyMedium),
                      ),
                    ],
                  ),
                ),
              if (description != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(description, style: text.bodyMedium),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const Divider(),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}
