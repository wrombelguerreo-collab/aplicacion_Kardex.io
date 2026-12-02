import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/molecules/sidebar_grupo.dart';

class Sidebar extends StatelessWidget {
  final int grupoActivo;
  final List<int> paginaPorGrupo;
  final ValueChanged<int> onGrupo;
  final void Function(int grupo, int pagina) onPagina;

  const Sidebar({
    super.key,
    required this.grupoActivo,
    required this.paginaPorGrupo,
    required this.onGrupo,
    required this.onPagina,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      margin: AppStyles.margenSidebar,
      padding: AppStyles.paddingSidebar,
      decoration: AppStyles.barraNavbar,
      clipBehavior: Clip.antiAlias,
      child: ListView(
        children: [
          for (int g = 0; g < grupos.length; g++)
            SidebarGrupo(
              grupo: grupos[g],
              activo: g == grupoActivo,
              paginaActiva: paginaPorGrupo[g],
              onGrupo: () => onGrupo(g),
              onPagina: (p) => onPagina(g, p),
            ),
        ],
      ),
    );
  }
}
