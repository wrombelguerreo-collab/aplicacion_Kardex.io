import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class BotonIcono extends StatelessWidget {
  final Widget Function(Color color) icono;
  final bool activo;
  final VoidCallback onTap;

  const BotonIcono({
    super.key,
    required this.icono,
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
        width: 40,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: activo ? AppColors.grafito : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: icono(activo ? AppColors.arena : AppColors.gris),
      ),
    );
  }
}
