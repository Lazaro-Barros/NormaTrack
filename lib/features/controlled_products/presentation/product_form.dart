import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/app_segmented_field.dart';
import '../../../app/widgets/app_text_field.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/confirm_dialog.dart';
import '../../../app/widgets/destructive_button.dart';
import '../../../app/widgets/field_error_text.dart';
import '../../../app/widgets/section_card.dart';
import '../../companies/domain/authority.dart';
import '../data/local_controlled_product_repository.dart';
import '../domain/controlled_product.dart';

Future<void> openProductForm(
  BuildContext context,
  String companyId, {
  ControlledProduct? product,
  bool fieldsLocked = false,
}) => Navigator.of(context).push<void>(
  MaterialPageRoute(
    builder: (_) => _ProductForm(
      companyId: companyId,
      product: product,
      fieldsLocked: fieldsLocked,
    ),
  ),
);

class _ProductForm extends ConsumerStatefulWidget {
  const _ProductForm({
    required this.companyId,
    this.product,
    required this.fieldsLocked,
  });

  final String companyId;
  final ControlledProduct? product;
  final bool fieldsLocked;

  @override
  ConsumerState<_ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends ConsumerState<_ProductForm> {
  late final _name = TextEditingController(text: widget.product?.name);
  // TODO(RF-PCT-02): confirmar kg como sugestão de unidade (C34).
  late final _unit = TextEditingController(text: widget.product?.unit ?? 'kg');
  late Authority? _authority = widget.product?.authority;
  bool _saving = false;
  bool _submitted = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _unit.dispose();
    super.dispose();
  }

  Future<void> _write(Future<void> Function() write) async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await write();
      if (mounted) Navigator.of(context).pop();
    } on ControlledProductException catch (error) {
      if (mounted) {
        setState(
          () => _error = switch (error.failure) {
            ControlledProductFailure.locked =>
              'Unidade e órgão estão vinculados ao histórico.',
            ControlledProductFailure.invalid => 'Confira os dados do produto.',
            ControlledProductFailure.unavailable =>
              'Produto ou módulo indisponível.',
          },
        );
      }
    } on Exception {
      if (mounted) {
        setState(() => _error = 'Não foi possível salvar. Tente de novo.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    final authority = _authority;
    if (_name.text.trim().isEmpty ||
        _unit.text.trim().isEmpty ||
        authority == null) {
      return;
    }
    final repo = ref.read(controlledProductRepositoryProvider);
    final product = widget.product;
    final input = ControlledProductInput(
      name: _name.text,
      unit: _unit.text,
      authority: authority,
    );
    await _write(
      () => product == null
          ? repo.createProduct(widget.companyId, input)
          : repo.updateProduct(widget.companyId, product.id, input),
    );
  }

  Future<void> _toggleArchive(ControlledProduct product) async {
    if (!product.isArchived) {
      final confirmed = await showConfirmDialog(
        context,
        title: 'Desativar produto?',
        message: 'O produto continuará disponível para consulta.',
        confirmLabel: 'Desativar',
        destructive: true,
      );
      if (!confirmed || !mounted || _saving) return;
    }
    final repo = ref.read(controlledProductRepositoryProvider);
    await _write(
      () => repo.setArchived(widget.companyId, product.id, !product.isArchived),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      appBar: AppBar(
        title: BandTitle(
          title: product == null ? 'Novo produto' : 'Editar produto',
        ),
      ),
      body: ListView(
        padding: AppSpacing.screen.copyWith(
          top: AppSpacing.lg,
          bottom: AppSpacing.lg,
        ),
        children: [
          SectionCard(
            title: 'Cadastro',
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Nome',
                      controller: _name,
                      required: true,
                      errorText: _submitted && _name.text.trim().isEmpty
                          ? 'Informe o nome.'
                          : null,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'Unidade',
                      readOnly: widget.fieldsLocked,
                      controller: _unit,
                      required: true,
                      errorText: _submitted && _unit.text.trim().isEmpty
                          ? 'Informe a unidade.'
                          : null,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppSegmentedField<Authority>(
                      label: 'Órgão',
                      required: true,
                      segments: {
                        for (final a in controlledProductAuthorities)
                          a: a == Authority.federalPolice
                              ? a.label
                              : a.shortLabel,
                      },
                      selected: _authority,
                      helperText: widget.fieldsLocked
                          ? 'Unidade e órgão vinculados ao histórico.'
                          : null,
                      onChanged: _saving || widget.fieldsLocked
                          ? null
                          : (a) => setState(() => _authority = a),
                      errorText: _submitted && _authority == null
                          ? 'Selecione o órgão.'
                          : null,
                    ),
                    if (_error case final error?) ...[
                      const SizedBox(height: AppSpacing.md),
                      FieldErrorText(error),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (product != null) ...[
            const SizedBox(height: AppSpacing.lg),
            if (product.isArchived)
              OutlinedButton(
                onPressed: _saving ? null : () => _toggleArchive(product),
                child: const Text('Reativar produto'),
              )
            else
              DestructiveButton(
                label: 'Desativar produto',
                onPressed: _saving ? null : () => _toggleArchive(product),
              ),
          ],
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
}
