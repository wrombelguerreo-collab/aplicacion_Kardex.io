import 'package:flutter/material.dart';
import '../atoms/app_button.dart';
import '../../data/nav_data.dart';

class NavItem extends StatelessWidget {
  final GrupoData data;
  final bool activo;
  final VoidCallback onSelect;
  final double escala;
  const NavItem({
    super.key,
    required this.data,
    required this.activo,
    required this.onSelect,
    this.escala = 1.0,
  });
  @override
  Widget build(BuildContext contex) {
    return Button(
      texto: data.texto,
      icono: data.icono,
      activo: activo,
      escala: escala,
      onPressed: onSelect,
    );
  }
}
