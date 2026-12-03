import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../domain/company.dart';
import '../domain/module_type.dart';
import 'company_labels.dart';
import 'company_gate.dart';

/// Carrega a empresa e confere o módulo da rota antes de montar a tela:
/// "Módulo não encontrado" (slug inválido ou diferente de [only]), "Módulo
/// desligado", "Empresa não encontrada" ou carregando.
class ModuleGate extends StatelessWidget {
  const ModuleGate({
    super.key,
    required this.companyId,
    required this.slug,
    this.only,
    required this.builder,
  });

  final String companyId;
  final String slug;

  /// Se informado, só esse módulo é aceito (ex.: Ruídos só no Ambiental).
  final ModuleType? only;
  final Widget Function(
    BuildContext context,
    Company company,
    ModuleType module,
  )
  builder;

  @override
  Widget build(BuildContext context) {
    final module = moduleFromSlug(slug);
    if (module == null || (only != null && module != only)) {
      return gateMessage(
        icon: Icons.help_outline,
        title: 'Módulo não encontrado',
        message: 'Volte e escolha o módulo de novo.',
        actionLabel: 'Voltar',
        onAction: () => context.go(AppRoutes.company(companyId)),
      );
    }
    return CompanyGate(
      companyId: companyId,
      builder: (context, company) => company.hasModule(module)
          ? builder(context, company, module)
          : gateMessage(
              icon: module.icon,
              title: 'Módulo desligado',
              message:
                  'Ligue o módulo no cadastro da empresa para ver os '
                  'prazos.',
              actionLabel: 'Editar empresa',
              onAction: () => context.go(AppRoutes.editCompany(companyId)),
            ),
    );
  }
}
