import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class BotonPrimario extends StatelessWidget {
  final String texto;
  final String? icono;
  final VoidCallback? onTap;
  final bool expandido;

  /// Muestra solo el ícono (cuadrado). Necesita que `icono` no sea null.
  final bool soloIcono;

  const BotonPrimario({
    super.key,
    required this.texto,
    this.icono,
    this.onTap,
    this.expandido = false,
    this.soloIcono = false,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius radio = BorderRadius.circular(14);
    final bool compacto = soloIcono && icono != null;

    final Widget contenido = compacto
        ? Center(
            child: AppIcon(icono!, tamano: 20, color: AppColors.carbonProfundo),
          )
        : Row(
            mainAxisSize: expandido ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icono != null) ...[
                AppIcon(icono!, tamano: 18, color: AppColors.carbonProfundo),
                const SizedBox(width: 8),
              ],
              Text(
                texto,
                style: TextStyle(
                  color: AppColors.carbonProfundo,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          );

    final Widget boton = Material(
      color: AppColors.arena,
      borderRadius: radio,
      child: InkWell(
        onTap: onTap,
        borderRadius: radio,
        child: Container(
          height: 46,
          width: compacto ? 46 : null,
          padding: compacto
              ? EdgeInsets.zero
              : const EdgeInsets.symmetric(horizontal: 18),
          child: contenido,
        ),
      ),
    );

    return compacto ? Tooltip(message: texto, child: boton) : boton;
  }
}
