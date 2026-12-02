import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/widgets/nav_row.dart';
import '../../../app/widgets/progress_dialog.dart';
import '../../../app/widgets/section_card.dart';
import '../../../core/providers.dart';
import '../domain/update.dart';
import 'update_flow.dart';
import 'update_providers.dart';

/// Seção Sobre de Ajustes: versão instalada e "Procurar atualização"
/// (RNF-07, task 022).
class AboutSection extends ConsumerStatefulWidget {
  const AboutSection({super.key});

  @override
  ConsumerState<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends ConsumerState<AboutSection> {
  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          persist: false,
          duration: const Duration(seconds: 4),
        ),
      );
  }

  Future<void> _check() async {
    final installed = ref.read(installedVersionProvider).value;
    if (installed == null) return;
    final settings = ref.read(updateSettingsProvider);
    final now = ref.read(clockProvider)();
    final result = await showProgressDialog(
      context,
      'Procurando atualização…',
      checkForUpdate(ref.read(updateSourceProvider), installed),
    );
    if (!mounted) return;
    switch (result) {
      case UpdateCheckFailed(:final failure):
        _snack(updateCheckFailureMessage(failure));
      case UpToDate():
        await settings.setLastCheckAt(now);
        if (mounted) _snack('Você está na versão mais recente');
      case UpdateAvailable(:final info):
        await settings.setLastCheckAt(now);
        if (!mounted) return;
        await offerUpdate(
          context,
          info: info,
          installed: installed,
          installer: ref.read(updateInstallerProvider),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final installed = ref.watch(installedVersionProvider);
    return SectionCard(
      title: 'Sobre',
      children: [
        NavRow(
          leadingIcon: Icons.info_outline,
          title: 'NormaTrack',
          subtitle: installed.hasValue ? 'Versão ${installed.value}' : null,
        ),
        NavRow(
          leadingIcon: Icons.system_update_outlined,
          title: 'Procurar atualização',
          subtitle: 'Baixa a versão mais nova, se houver',
          onTap: installed.hasValue ? _check : null,
        ),
      ],
    );
  }
}
