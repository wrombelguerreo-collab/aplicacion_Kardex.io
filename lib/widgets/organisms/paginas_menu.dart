import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/molecules/sidebar_item.dart';

class PaginasMenu extends StatelessWidget {
  final GrupoData grupo;
  final int paginaActiva;
  final ValueChanged<int> onPagina;

  const PaginasMenu({
    super.key,
    required this.grupo,
    required this.paginaActiva,
    required this.onPagina,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: math.min(260, MediaQuery.sizeOf(context).width - 40),
      padding: AppStyles.paddingSidebar,
      decoration: AppStyles.barraNavbar,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int p = 0; p < grupo.paginas.length; p++)
            SidebarItem(
              texto: grupo.paginas[p].texto,
              icono: grupo.paginas[p].icono,
              activo: p == paginaActiva,
              onTap: () => onPagina(p),
            ),
        ],
      ),
    );
  }
}
