import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class AppThemeToggle extends StatelessWidget {
  final bool mostrarEtiqueta;

  const AppThemeToggle({super.key, this.mostrarEtiqueta = true});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appThemeController,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mostrarEtiqueta)
              Text(
                appThemeController.esOscuro ? 'Oscuro' : 'Claro',
                style: AppStyles.textoSecundario,
              ),
            if (mostrarEtiqueta) const SizedBox(width: 8),
            AppIcon(
              appThemeController.esOscuro ? AppIcons.luna : AppIcons.sol,
              tamano: 24,
            ),
            const SizedBox(width: 8),
            Switch.adaptive(
              value: appThemeController.esOscuro,
              activeThumbColor: AppColors.arena,
              onChanged: (_) => appThemeController.alternar(),
            ),
          ],
        );
      },
    );
  }
}
