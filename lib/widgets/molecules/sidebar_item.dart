import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class SidebarItem extends StatefulWidget {
  final String texto;
  final String icono;
  final bool activo;
  final bool conFondo; // false para el grupo, true para las páginas
  final double sangria; // espacio a la izquierda
  final Widget? trailing; // aquí irá el chevron en el paso 3
  final VoidCallback onTap;

  const SidebarItem({
    super.key,
    required this.texto,
    required this.icono,
    required this.activo,
    required this.onTap,
    this.conFondo = true,
    this.sangria = 0,
    this.trailing,
  });

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final Color color = widget.activo ? AppColors.arena : AppColors.gris;
    final double escala = NavAnim.escalaLista(
      esActivo: widget.activo,
      esHover: _hover,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: NavAnim.duracion,
          curve: NavAnim.curve,
          margin: EdgeInsets.only(left: widget.sangria),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: widget.activo && widget.conFondo
                ? AppColors.grafito
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              AnimatedScale(
                scale: escala,
                duration: NavAnim.duracion,
                curve: NavAnim.curve,
                child: AppIcon(widget.icono, tamano: 20, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AnimatedScale(
                  scale: escala,
                  alignment: Alignment.centerLeft,
                  duration: NavAnim.duracion,
                  curve: NavAnim.curve,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.texto,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.textoNavbar.copyWith(
                        color: color,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.trailing != null) widget.trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
