import 'package:flutter/material.dart';
import '../../style/responsive_styles.dart';
import '../../style/style.dart';
import 'app_icons.dart';

class Button extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final String? icono;
  final bool activo;
  final double escala;

  const Button({
    super.key,
    required this.texto,
    required this.onPressed,
    this.icono,
    this.activo = false,
    this.escala = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    final Color colorActual = activo ? AppColors.arena : AppColors.gris;
    if (icono == null) {
      return ElevatedButton(
        style: AppStyles.boton,
        onPressed: onPressed,
        child: Text(texto),
      );
    }
    return TextButton(
      style: AppStyles.botonNavbarEstado(activo),
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: NavAnim.duracion,
            curve: NavAnim.curve,
            height: RStyles.iconoNavbar(context) * escala,
            width: RStyles.iconoNavbar(context) * escala,
            child: AppIcon(
              icono!,
              tamano: RStyles.iconoNavbar(context) * escala,
              color: colorActual,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            texto,
            style: TextStyle(
              color: colorActual,
              fontSize: RStyles.textoNavbar(context),
            ),
          ),
        ],
      ),
    );
  }
}
