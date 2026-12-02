import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class ChipFiltro extends StatelessWidget {
  final String texto;
  final bool activo;
  final VoidCallback onTap;

  const ChipFiltro({
    super.key,
    required this.texto,
    required this.activo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: NavAnim.duracion,
        curve: NavAnim.curve,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: activo ? AppColors.grafito : AppColors.carbon,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: activo ? AppColors.arena : AppColors.grafito,
          ),
        ),
        child: Text(
          texto,
          style: AppStyles.textoNavbar.copyWith(
            color: activo ? AppColors.arena : AppColors.gris,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
