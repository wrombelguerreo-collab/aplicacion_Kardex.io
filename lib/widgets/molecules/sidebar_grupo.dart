import 'dart:async';
import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';
import 'package:widgets/widgets/molecules/sidebar_item.dart';

class SidebarGrupo extends StatefulWidget {
  final GrupoData grupo;
  final bool activo; // este grupo contiene la página activa
  final int paginaActiva;
  final VoidCallback onGrupo;
  final ValueChanged<int> onPagina;

  const SidebarGrupo({
    super.key,
    required this.grupo,
    required this.activo,
    required this.paginaActiva,
    required this.onGrupo,
    required this.onPagina,
  });

  @override
  State<SidebarGrupo> createState() => _SidebarGrupoState();
}

class _SidebarGrupoState extends State<SidebarGrupo> {
  bool _hover = false;
  Timer? _timer;

  void _entrar() {
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _hover = true);
    });
  }

  void _salir() {
    _timer?.cancel();
    if (_hover) setState(() => _hover = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool abierto = widget.activo || _hover;

    return MouseRegion(
      onEnter: (_) => _entrar(),
      onExit: (_) => _salir(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SidebarItem(
            texto: widget.grupo.texto,
            icono: widget.grupo.icono,
            activo: widget.activo,
            conFondo: false,
            onTap: widget.onGrupo,
            trailing: AnimatedRotation(
              turns: abierto ? 0.25 : 0,
              duration: NavAnim.duracion,
              curve: NavAnim.curve,
              child: AppIcon(
                AppIcons.chevron,
                tamano: 16,
                color: widget.activo ? AppColors.arena : AppColors.gris,
              ),
            ),
          ),
          AnimatedSize(
            duration: NavAnim.duracion,
            curve: NavAnim.curve,
            alignment: Alignment.topCenter,
            child: abierto
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int p = 0; p < widget.grupo.paginas.length; p++)
                        SidebarItem(
                          texto: widget.grupo.paginas[p].texto,
                          icono: widget.grupo.paginas[p].icono,
                          activo: widget.activo && p == widget.paginaActiva,
                          sangria: 20,
                          onTap: () => widget.onPagina(p),
                        ),
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
