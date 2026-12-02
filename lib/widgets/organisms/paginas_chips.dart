import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class PaginasChips extends StatelessWidget {
  final GrupoData grupo;
  final int paginaActiva;
  final ValueChanged<int> onPagina;

  const PaginasChips({
    super.key,
    required this.grupo,
    required this.paginaActiva,
    required this.onPagina,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: grupo.paginas.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, p) {
          final bool activo = p == paginaActiva;
          final Color color = activo ? AppColors.arena : AppColors.gris;
          final pagina = grupo.paginas[p];

          return GestureDetector(
            onTap: () => onPagina(p),
            child: AnimatedContainer(
              duration: NavAnim.duracion,
              curve: NavAnim.curve,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: activo ? AppColors.grafito : AppColors.carbon,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  AnimatedScale(
                    scale: NavAnim.escalaLista(
                      esActivo: activo,
                      esHover: false,
                    ),
                    duration: NavAnim.duracion,
                    curve: NavAnim.curve,
                    child: AppIcon(pagina.icono, tamano: 18, color: color),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    pagina.texto,
                    style: AppStyles.textoNavbar.copyWith(
                      color: color,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
