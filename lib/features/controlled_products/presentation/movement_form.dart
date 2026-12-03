import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/formatters/decimal_input_formatter.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/app_text_field.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/field_error_text.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../../core/utils/date_format.dart';
import '../data/local_controlled_product_repository.dart';
import '../domain/controlled_product.dart';
import '../domain/controlled_product_movement.dart';

Future<DateTime?> openMovementForm(
  BuildContext context,
  ControlledProduct product,
  MovementType type,
) => Navigator.of(context).push<DateTime>(
  MaterialPageRoute(
    builder: (_) => _MovementForm(product: product, type: type),
  ),
);

class _MovementForm extends ConsumerStatefulWidget {
  const _MovementForm({required this.product, required this.type});

  final ControlledProduct product;
  final MovementType type;

  @override
  ConsumerState<_MovementForm> createState() => _MovementFormState();
}

class _MovementFormState extends ConsumerState<_MovementForm> {
  final _quantity = TextEditingController();
  final _invoice = TextEditingController();
  late DateTime _date = ref.read(todayProvider);
  late final _dateText = TextEditingController(text: formatDate(_date));
  bool _saving = false;
  String? _quantityError;
  String? _error;

  bool get _inbound => widget.type == MovementType.inbound;

  @override
  void dispose() {
    _quantity.dispose();
    _invoice.dispose();
    _dateText.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = ref.read(todayProvider);
    final date = await showDatePicker(
      context: context,
      initialDate: _date.isAfter(today) ? today : _date,
      firstDate: DateTime(1),
      lastDate: today,
    );
    if (date != null && mounted) {
      setState(() {
        _date = date;
        _dateText.text = formatDate(date);
        _error = null;
      });
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    final quantity = StockQuantity.tryParse(_quantity.text);
    if (quantity == null) {
      setState(() => _quantityError = 'Informe uma quantidade maior que zero.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    final repo = ref.read(controlledProductRepositoryProvider);
    final date = _date;
    try {
      await repo.recordMovement(
        widget.product,
        type: widget.type,
        date: date,
        quantity: quantity,
        invoiceNumber: _inbound ? _invoice.text : null,
      );
      if (mounted) Navigator.of(context).pop(date);
    } on MovementException catch (error) {
      if (mounted) {
        setState(
          () => _error = switch (error.failure) {
            MovementFailure.insufficientStock =>
              'Saldo insuficiente para este consumo na sequência do estoque.',
            MovementFailure.invalidDate => 'Selecione uma data até hoje.',
            MovementFailure.invalidInvoice => 'Confira a nota fiscal.',
          },
        );
      }
    } on ControlledProductException catch (error) {
      if (mounted) {
        setState(
          () => _error = error.failure == ControlledProductFailure.locked
              ? 'O cadastro mudou. Reabra o lançamento para conferir unidade e órgão.'
              : 'O produto está indisponível para lançamentos.',
        );
      }
    } on Exception {
      if (mounted) {
        setState(() => _error = 'Não foi possível registrar. Tente de novo.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: BandTitle(
        title: _inbound ? 'Dar entrada' : 'Registrar consumo',
        subtitle: widget.product.name,
      ),
    ),
    body: ListView(
      padding: AppSpacing.screen.copyWith(
        top: AppSpacing.lg,
        bottom: AppSpacing.lg,
      ),
      children: [
        SectionCard(
          title: 'Movimentação',
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  AppTextField(
                    label: 'Data',
                    required: true,
                    controller: _dateText,
                    readOnly: true,
                    tabular: true,
                    onTap: _saving ? null : _pickDate,
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: 'Quantidade (${widget.product.unit})',
                    required: true,
                    controller: _quantity,
                    tabular: true,
                    readOnly: _saving,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      DecimalInputFormatter(
                        decimals: StockQuantity.fractionDigits,
                        maxIntegerDigits: StockQuantity.integerDigits,
                      ),
                    ],
                    helperText: 'Até três casas decimais.',
                    errorText: _quantityError,
                    onChanged: (_) => setState(() {
                      _quantityError = null;
                      _error = null;
                    }),
                  ),
                  if (_inbound) ...[
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'Nº da NF (opcional)',
                      controller: _invoice,
                      readOnly: _saving,
                      tabular: true,
                    ),
                  ],
                  if (_error case final error?) ...[
                    const SizedBox(height: AppSpacing.md),
                    FieldErrorText(error),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    ),
    bottomNavigationBar: AppActionBar(
      children: [
        Expanded(
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Salvar'),
          ),
        ),
      ],
    ),
  );
}
