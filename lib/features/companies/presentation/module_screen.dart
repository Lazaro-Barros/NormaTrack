import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../measurements/presentation/monitoring_section.dart';
import '../domain/module_type.dart';
import 'company_labels.dart';
import 'module_gate.dart';

/// Lançamentos do módulo da empresa.
class ModuleScreen extends ConsumerWidget {
  const ModuleScreen({super.key, required this.companyId, required this.slug});
  final String companyId;
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ModuleGate(
    companyId: companyId,
    slug: slug,
    builder: (context, company, module) => Scaffold(
      appBar: AppBar(
        title: BandTitle(title: module.label, subtitle: company.displayName),
      ),
      body: module == ModuleType.qualityControl
          // TODO(RF-QUA-01): telas do Controle de Qualidade (Fase 4).
          ? EmptyState(
              icon: module.icon,
              title: 'Produtos e lotes em breve',
              message:
                  'O cadastro de produtos, compras de matéria-prima, '
                  'lotes e estoque chega numa próxima versão.',
            )
          : ListView(
              padding: AppSpacing.screen.copyWith(
                top: AppSpacing.lg,
                bottom: AppSpacing.xl,
              ),
              children: [
                if (module == ModuleType.environmental)
                  MonitoringSection(
                    companyId: company.id,
                    today: ref.watch(todayProvider),
                  )
                else
                  SectionCard(
                    title: 'Estoque',
                    children: [
                      NavRow(
                        leadingIcon: Icons.inventory_2_outlined,
                        title: 'Produtos cadastrados',
                        onTap: () => context.go(AppRoutes.products(company.id)),
                      ),
                    ],
                  ),
              ],
            ),
    ),
  );
}
