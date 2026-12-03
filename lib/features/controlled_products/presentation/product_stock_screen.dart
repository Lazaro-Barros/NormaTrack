import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/empty_state.dart';
import '../../../app/widgets/info_row.dart';
import '../../../app/widgets/period_navigator.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../../core/utils/date_format.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/module_gate.dart';
import '../data/local_controlled_product_repository.dart';
import '../domain/controlled_product.dart';
import '../domain/controlled_product_movement.dart';
import 'movement_form.dart';
import 'product_form.dart';
import 'products_screen.dart';

typedef _ProductKey = ({String companyId, String productId});

final _movementsProvider = StreamProvider.autoDispose
    .family<List<ControlledProductMovement>, _ProductKey>(
      (ref, key) => ref
          .watch(controlledProductRepositoryProvider)
          .watchMovements(key.companyId, key.productId),
    );

class ProductStockScreen extends StatelessWidget {
  const ProductStockScreen({
    super.key,
    required this.companyId,
    required this.slug,
    required this.productId,
  });

  final String companyId;
  final String slug;
  final String productId;

  @override
  Widget build(BuildContext context) => ModuleGate(
    companyId: companyId,
    slug: slug,
    only: ModuleType.controlledProducts,
    builder: (_, company, _) => _ProductStock(
      productKey: (companyId: company.id, productId: productId),
    ),
  );
}

class _ProductStock extends ConsumerStatefulWidget {
  const _ProductStock({required this.productKey});

  final _ProductKey productKey;

  @override
  ConsumerState<_ProductStock> createState() => _ProductStockState();
}

class _ProductStockState extends ConsumerState<_ProductStock> {
  DateTime? _selectedMonth;

  DateTime _monthOf(DateTime date) => DateTime(date.year, date.month);

  Future<void> _record(ControlledProduct product, MovementType type) async {
    final date = await openMovementForm(context, product, type);
    if (date != null && mounted) {
      setState(() {
        final today = ref.read(todayProvider);
        final recordedMonth = _monthOf(date);
        _selectedMonth = recordedMonth == _monthOf(today)
            ? null
            : recordedMonth;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final key = widget.productKey;
    final products = ref.watch(productsProvider(key.companyId));
    return products.when(
      data: (items) {
        final product = items
            .where((item) => item.id == key.productId)
            .firstOrNull;
        if (product == null) {
          return _message(
            Icons.inventory_2_outlined,
            'Produto não encontrado',
            'Volte à lista de produtos cadastrados.',
          );
        }
        return _buildStock(context, product);
      },
      error: (_, _) => _message(
        Icons.error_outline,
        'Não foi possível carregar o produto',
        'Tente abrir a tela de novo.',
      ),
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _message(IconData icon, String title, String message) => Scaffold(
    appBar: AppBar(),
    body: EmptyState(icon: icon, title: title, message: message),
  );

  Widget _buildStock(BuildContext context, ControlledProduct product) {
    final currentMonth = _monthOf(ref.watch(todayProvider));
    final selected = _selectedMonth;
    final month = selected == null || selected.isAfter(currentMonth)
        ? currentMonth
        : selected;
    final isCurrentMonth = month == currentMonth;
    final movements = ref.watch(_movementsProvider(widget.productKey));
    final items = movements.asData?.value;
    final localizations = MaterialLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: BandTitle(
          title: product.name,
          subtitle: product.authority.label,
        ),
        actions: [
          IconButton(
            tooltip: 'Editar produto',
            onPressed: items == null
                ? null
                : () => openProductForm(
                    context,
                    product.companyId,
                    product: product,
                    fieldsLocked: items.isNotEmpty,
                  ),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            PeriodNavigator.heightOf(context) + AppSpacing.lg,
          ),
          child: Padding(
            padding: AppSpacing.screen.copyWith(bottom: AppSpacing.lg),
            child: PeriodNavigator(
              title: localizations.formatMonthYear(month),
              subtitle: isCurrentMonth ? 'Mês atual' : 'Competência consultada',
              previousTooltip: 'Mês anterior',
              nextTooltip: 'Próximo mês',
              onPrevious: month == DateTime(1)
                  ? null
                  : () => setState(
                      () => _selectedMonth = DateTime(
                        month.year,
                        month.month - 1,
                      ),
                    ),
              onNext: isCurrentMonth
                  ? null
                  : () => setState(() {
                      final next = DateTime(month.year, month.month + 1);
                      _selectedMonth = next == currentMonth ? null : next;
                    }),
            ),
          ),
        ),
      ),
      body: movements.when(
        data: (records) =>
            _content(product, StockHistory(records), month, isCurrentMonth),
        error: (_, _) => const EmptyState(
          icon: Icons.error_outline,
          title: 'Não foi possível carregar o estoque',
          message: 'Tente abrir a tela de novo.',
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
      bottomNavigationBar: product.isArchived || items == null
          ? null
          : AppActionBar(
              children: [
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: () => _record(product, MovementType.inbound),
                    child: const Text(
                      'Dar entrada',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    onPressed: () => _record(product, MovementType.consumption),
                    child: const Text(
                      'Registrar consumo',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _content(
    ControlledProduct product,
    StockHistory history,
    DateTime month,
    bool isCurrentMonth,
  ) {
    final summary = history.summarize(month);
    String amount(BigInt value) => '${_formatQuantity(value)} ${product.unit}';
    return ListView(
      padding: AppSpacing.screen.copyWith(
        top: AppSpacing.lg,
        bottom: AppSpacing.lg,
      ),
      children: [
        SectionCard(
          title: 'Estoque atual',
          children: [
            InfoRow(
              label: 'Saldo disponível',
              lines: [amount(history.available)],
            ),
            if (product.isArchived)
              const InfoRow(label: 'Situação', lines: ['Desativado']),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        SectionCard(
          title: 'Resumo mensal',
          children: [
            InfoRow(label: 'Saldo inicial', lines: [amount(summary.opening)]),
            InfoRow(
              label: 'Total de entradas',
              lines: [amount(summary.inbound)],
            ),
            InfoRow(
              label: 'Total consumido',
              lines: [amount(summary.consumed)],
            ),
            InfoRow(
              label: isCurrentMonth ? 'Saldo até hoje' : 'Saldo final do mês',
              lines: [amount(summary.closing)],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        SectionCard(
          title: 'Histórico da competência',
          children: [
            if (summary.movements.isEmpty)
              const Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Text('Sem movimentações neste mês'),
              )
            else
              for (final movement in summary.movements.reversed)
                InfoRow(
                  label: switch (movement.type) {
                    MovementType.inbound => 'Entrada',
                    MovementType.consumption => 'Consumo',
                  },
                  lines: [
                    amount(BigInt.from(movement.quantity.milliunits)),
                    formatDate(movement.date),
                    if (movement.invoiceNumber case final invoice?)
                      'NF $invoice',
                  ],
                ),
          ],
        ),
      ],
    );
  }
}

String _formatQuantity(BigInt milliunits) {
  final scale = BigInt.from(StockQuantity.scale);
  final whole = milliunits ~/ scale;
  final fraction = milliunits.remainder(scale);
  if (fraction == BigInt.zero) return '$whole';
  final digits = fraction.toString().padLeft(StockQuantity.fractionDigits, '0');
  return '$whole,${digits.replaceFirst(RegExp(r'0+$'), '')}';
}
