import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/style/responsive_styles.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/molecules/nav_item.dart';
import 'package:widgets/widgets/organisms/paginas_menu.dart';

class Navbar extends StatefulWidget {
  final int grupoActivo;
  final int paginaActiva;
  final bool menuAbierto;
  final ValueChanged<int> onGrupo;
  final ValueChanged<int> onPagina;

  const Navbar({
    super.key,
    required this.grupoActivo,
    required this.paginaActiva,
    required this.menuAbierto,
    required this.onGrupo,
    required this.onPagina,
  });

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _hoverIndex = -1;

  @override
  Widget build(BuildContext context) {
    final int n = grupos.length;
    final double x = n <= 1 ? 0 : -1 + 2 * widget.grupoActivo / (n - 1);

    return Padding(
      padding: RStyles.margenNavbar(context),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: RStyles.anchoMaxNavbar(context),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Lista que sube desde el botón
              AnimatedSize(
                duration: NavAnim.duracion,
                curve: NavAnim.curve,
                alignment: Alignment.bottomCenter,
                child: widget.menuAbierto
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: AnimatedAlign(
                          duration: NavAnim.duracion,
                          curve: NavAnim.curve,
                          alignment: Alignment(x, 0),
                          child: PaginasMenu(
                            grupo: grupos[widget.grupoActivo],
                            paginaActiva: widget.paginaActiva,
                            onPagina: widget.onPagina,
                          ),
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
              // La barra de siempre
              Container(
                padding: AppStyles.paddingNavbar,
                decoration: AppStyles.barraNavbar,
                child: Row(
                  children: [
                    for (int i = 0; i < n; i++) ...[
                      if (i > 0) const SizedBox(width: 4),
                      Expanded(
                        child: MouseRegion(
                          onEnter: (_) => setState(() => _hoverIndex = i),
                          onExit: (_) => setState(() => _hoverIndex = -1),
                          child: NavItem(
                            data: grupos[i],
                            activo: i == widget.grupoActivo,
                            escala: NavAnim.escala(
                              esActivo: i == widget.grupoActivo,
                              esHover: i == _hoverIndex,
                            ),
                            onSelect: () => widget.onGrupo(i),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
