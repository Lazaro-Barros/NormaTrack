import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/widgets/app_action_bar.dart';
import '../../../app/widgets/app_multi_choice_field.dart';
import '../../../app/widgets/band_title.dart';
import '../../../app/widgets/field_error_text.dart';
import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/today.dart';
import '../../../core/utils/date_format.dart';
import '../../companies/domain/module_type.dart';
import '../../companies/presentation/company_providers.dart';
import '../../measurements/domain/measurement_context.dart';
import '../domain/report.dart';
import 'report_providers.dart';

class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key, required this.companyId});

  final String companyId;

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  late DateTime _from;
  late DateTime _to;
  Set<MeasurementContext> _contents = MeasurementContext.values.toSet();
  bool _busy = false;
  bool _validate = false;
  bool get _invalidInterval => _from.isAfter(_to);

  @override
  void initState() {
    super.initState();
    final today = ref.read(todayProvider);
    _from = DateTime(today.year, today.month);
    _to = DateTime(today.year, today.month + 1, 0);
  }

  Future<void> _pickDate({required bool start}) async {
    final label = start ? 'Data inicial' : 'Data final';
    final initial = start ? _from : _to;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year < 1900 ? initial.year : 1900),
      lastDate: DateTime(initial.year > 2100 ? initial.year : 2100, 12, 31),
      helpText: label,
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (start) {
        _from = picked;
      } else {
        _to = picked;
      }
    });
  }

  Future<void> _generate() async {
    if (_busy) return;
    setState(() => _validate = true);
    if (_invalidInterval || _contents.isEmpty) return;
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final request = ReportRequest(
      companyId: widget.companyId,
      from: _from,
      to: _to,
      contexts: _contents,
    );
    setState(() => _busy = true);
    try {
      final share = ref.read(reportShareProvider);
      final report = await ref.read(loadReportProvider)(request);
      if (!mounted) return;
      if (report.isEmpty) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text(
              'Nenhum lançamento para o período e conteúdo selecionados.',
            ),
          ),
        );
        return;
      }
      await share.share(report);
    } on Exception {
      _showError(messenger);
    } on StateError {
      _showError(messenger);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showError(ScaffoldMessengerState messenger) {
    if (!mounted) return;
    messenger.showSnackBar(
      const SnackBar(
        content: Text(
          'Não foi possível gerar ou compartilhar a planilha. Tente novamente.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final company = ref.watch(companyProvider(widget.companyId));
    final available =
        company.value?.hasModule(ModuleType.environmental) == true;
    return Scaffold(
      appBar: AppBar(
        title: BandTitle(
          title: 'Gerar relatório',
          subtitle: company.value?.displayName,
        ),
      ),
      body: available
          ? _buildFilters(context)
          : Center(
              child: company.isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Empresa com módulo Ambiental indisponível.'),
            ),
      bottomNavigationBar: available
          ? AppActionBar(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busy ? null : _generate,
                    icon: _busy
                        ? const SizedBox.square(
                            dimension: AppSpacing.lg,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.share_outlined),
                    label: Text(
                      _busy ? 'Preparando planilha…' : 'Gerar e compartilhar',
                    ),
                  ),
                ),
              ],
            )
          : null,
    );
  }

  Widget _buildFilters(BuildContext context) {
    return ListView(
      padding: AppSpacing.screen.copyWith(
        top: AppSpacing.lg,
        bottom: AppSpacing.lg,
      ),
      children: [
        SectionCard(
          title: 'Período',
          description: 'Inclui lançamentos cujo período inteiro cabe nas datas escolhidas.',
          children: [
            _dateRow(context, 'Data inicial', _from, start: true),
            _dateRow(context, 'Data final', _to, start: false),
          ],
        ),
        if (_validate && _invalidInterval) ...[
          const SizedBox(height: AppSpacing.sm),
          const FieldErrorText(
            'A data final deve ser igual ou posterior à inicial.',
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: AppMultiChoiceField<MeasurementContext>(
              label: 'Conteúdo',
              options: {
                for (final context in MeasurementContext.values)
                  context: context.stationLabel ?? context.label,
              },
              selected: _contents,
              onChanged: _busy
                  ? null
                  : (contents) => setState(() => _contents = contents),
              errorText: _validate && _contents.isEmpty
                  ? 'Selecione pelo menos um conteúdo.'
                  : null,
              helperText: 'Formato Excel (.xlsx)',
            ),
          ),
        ),
      ],
    );
  }

  Widget _dateRow(
    BuildContext context,
    String label,
    DateTime date, {
    required bool start,
  }) {
    return NavRow(
      leadingIcon: Icons.calendar_today_outlined,
      title: label,
      trailing: Text(
        formatDate(date),
        style: AppTypography.tabular(Theme.of(context).textTheme.bodyMedium),
      ),
      stackTrailing: true,
      onTap: _busy ? null : () => _pickDate(start: start),
    );
  }
}
