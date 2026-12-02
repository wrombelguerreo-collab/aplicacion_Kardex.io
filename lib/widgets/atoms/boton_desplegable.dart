import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class BotonDesplegable extends StatelessWidget {
  final String etiqueta;
  final String? valor;
  final bool activo;

  const BotonDesplegable({
    super.key,
    required this.etiqueta,
    this.valor,
    this.activo = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: NavAnim.duracion,
      curve: NavAnim.curve,
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.carbon,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: activo ? AppColors.arena : AppColors.grafito),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 13),
              children: [
                TextSpan(
                  text: etiqueta,
                  style: TextStyle(color: AppColors.gris),
                ),
                if (valor != null)
                  TextSpan(
                    text: ' · $valor',
                    style: TextStyle(
                      color: AppColors.arena,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            maxLines: 1,
          ),
          const SizedBox(width: 8),
          RotatedBox(
            quarterTurns: 1,
            child: AppIcon(
              AppIcons.chevron,
              tamano: 16,
              color: activo ? AppColors.arena : AppColors.gris,
            ),
          ),
        ],
      ),
    );
  }
}
