import 'package:flutter/material.dart';
import 'package:widgets/models/tipo_vista.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';
import 'package:widgets/widgets/atoms/boton_icono.dart';

class VistaToggle extends StatelessWidget {
  final TipoVista vista;
  final ValueChanged<TipoVista> onSelect;

  const VistaToggle({super.key, required this.vista, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.carbon,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.grafito),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          BotonIcono(
            activo: vista == TipoVista.lista,
            onTap: () => onSelect(TipoVista.lista),
            icono: (c) => Icon(Icons.view_list_rounded, size: 20, color: c),
          ),
          BotonIcono(
            activo: vista == TipoVista.cuadricula,
            onTap: () => onSelect(TipoVista.cuadricula),
            icono: (c) => AppIcon(AppIcons.grid, tamano: 20, color: c),
          ),
        ],
      ),
    );
  }
}
