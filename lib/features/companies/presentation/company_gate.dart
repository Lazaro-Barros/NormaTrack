import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/widgets/empty_state.dart';
import '../domain/company.dart';
import 'company_providers.dart';

/// Carrega a empresa identificada pela rota.
class CompanyGate extends ConsumerWidget {
  const CompanyGate({
    super.key,
    required this.companyId,
    required this.builder,
  });

  final String companyId;
  final Widget Function(BuildContext context, Company company) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(companyProvider(companyId))) {
      AsyncValue(value: final Company company) => builder(context, company),
      AsyncValue(hasValue: true) || AsyncValue(hasError: true) => gateMessage(
        icon: Icons.apartment_outlined,
        title: 'Empresa não encontrada',
        message: 'Ela pode ter sido excluída.',
        actionLabel: 'Voltar',
        onAction: () => context.go(AppRoutes.companies),
      ),
      _ => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
    };
  }
}

Widget gateMessage({
  required IconData icon,
  required String title,
  required String message,
  required String actionLabel,
  required VoidCallback onAction,
}) => Scaffold(
  appBar: AppBar(),
  body: EmptyState(
    icon: icon,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
  ),
);
