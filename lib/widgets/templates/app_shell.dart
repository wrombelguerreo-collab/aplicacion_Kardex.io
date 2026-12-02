import 'package:flutter/material.dart';
import 'package:widgets/data/nav_data.dart';
import 'package:widgets/widgets/organisms/sidebar.dart';
import 'package:widgets/style/responsive.dart';
import 'package:widgets/widgets/organisms/navbar.dart';
import 'package:widgets/style/style.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _grupo = 0;
  final List<int> _paginaPorGrupo = List.filled(grupos.length, 0);

  int get _pagina => _paginaPorGrupo[_grupo];

  void _seleccionarGrupo(int g) {
    setState(() => _grupo = g);
  }

  void _seleccionarPagina(int g, int p) {
    setState(() {
      _grupo = g;
      _paginaPorGrupo[g] = p;
    });
  }

  bool _menuAbierto = false;

  void _tocarGrupoMovil(int g) {
    setState(() {
      if (g == _grupo) {
        _menuAbierto = !_menuAbierto;
      } else {
        _grupo = g;
        _menuAbierto = true;
      }
    });
  }

  void _elegirPaginaMovil(int p) {
    setState(() {
      _paginaPorGrupo[_grupo] = p;
      _menuAbierto = false;
    });
  }

  Widget _contenido() {
    final Widget pagina = grupos[_grupo].paginas[_pagina].pagina;

    return AnimatedSwitcher(
      duration: NavAnim.duracion,
      switchInCurve: NavAnim.curve,
      switchOutCurve: NavAnim.curve,
      layoutBuilder: (actual, anteriores) => Stack(
        fit: StackFit.expand,
        // ignore: use_null_aware_elements
        children: [...anteriores, if (actual != null) actual],
      ),
      child: KeyedSubtree(key: ValueKey('$_grupo-$_pagina'), child: pagina),
    );
  }

  @override
  Widget build(BuildContext context) {
    final disp = Responsive.de(context);
    final bool esEscritorio =
        disp == Dispositivo.laptop || disp == Dispositivo.pc;

    if (esEscritorio) {
      return Scaffold(
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Sidebar(
              grupoActivo: _grupo,
              paginaPorGrupo: _paginaPorGrupo,
              onGrupo: _seleccionarGrupo,
              onPagina: _seleccionarPagina,
            ),
            Expanded(child: _contenido()),
          ],
        ),
      );
    }
    //rama del estilo responsivo en mobiles
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(bottom: false, child: _contenido()),
          // Fondo atenuado: toca fuera para cerrar
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !_menuAbierto,
              child: AnimatedOpacity(
                opacity: _menuAbierto ? 1 : 0,
                duration: NavAnim.duracion,
                curve: NavAnim.curve,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => setState(() => _menuAbierto = false),
                  child: ColoredBox(color: AppColors.overlay),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Navbar(
              grupoActivo: _grupo,
              paginaActiva: _pagina,
              menuAbierto: _menuAbierto,
              onGrupo: _tocarGrupoMovil,
              onPagina: _elegirPaginaMovil,
            ),
          ),
        ],
      ),
    );
  }
}
