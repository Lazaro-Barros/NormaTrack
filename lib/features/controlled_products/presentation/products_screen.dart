import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../companies/domain/company.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../data/local_controlled_product_repository.dart';
import '../domain/controlled_product.dart';
import 'product_form.dart';

final productsProvider = StreamProvider.autoDispose
    .family<List<ControlledProduct>, String>(
      (ref, companyId) => ref
          .watch(controlledProductRepositoryProvider)
          .watchProducts(companyId),
    );

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({
    super.key,
    required this.companyId,
    required this.slug,
  });

  final String companyId;
  final String slug;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.controlledProducts,
    builder: (_, company, _) => _Products(company: company),
  );
}

class _Products extends ConsumerWidget {
  const _Products({required this.company});

  final Company company;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider(company.id));
    return Scaffold(
      appBar: AppBar(
        title: BandTitle(
          title: 'Produtos cadastrados',
          subtitle: company.displayName,
        ),
      ),
      body: products.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyState(
              icon: Icons.inventory_2_outlined,
              title: 'Nenhum produto cadastrado',
              message: 'Cadastre um produto para controlar seu estoque.',
            );
          }
          final active = items.where((p) => !p.isArchived).toList();
          final archived = items.where((p) => p.isArchived).toList();
          return ListView(
            padding: AppSpacing.screen.copyWith(
              top: AppSpacing.lg,
              bottom: AppSpacing.lg,
            ),
            children: [
              if (active.isNotEmpty) _section(context, 'Ativos', active),
              if (active.isNotEmpty && archived.isNotEmpty)
                const SizedBox(height: AppSpacing.lg),
              if (archived.isNotEmpty)
                _section(context, 'Desativados', archived),
            ],
          );
        },
        error: (_, _) => const EmptyState(
          icon: Icons.error_outline,
          title: 'Não foi possível carregar os produtos',
          message: 'Tente abrir a tela de novo.',
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      bottomNavigationBar: AppActionBar(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: () => openProductForm(context, company.id),
              icon: const Icon(Icons.add),
              label: const Text('Novo produto'),
            ),
          ),
        ],
      ),
    );
  }

  SectionCard _section(
    BuildContext context,
    String title,
    List<ControlledProduct> products,
  ) => SectionCard(
    title: title,
    children: [
      for (final product in products)
        NavRow(
          title: product.name,
          subtitle: '${product.authority.label} · ${product.unit}',
          onTap: () => context.go(AppRoutes.product(company.id, product.id)),
        ),
    ],
  );
}
