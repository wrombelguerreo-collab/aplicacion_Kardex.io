import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class UsuariosPage extends StatelessWidget {
  const UsuariosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Usuarios y permisos',
      subtitulo: 'Acceso al sistema',
      accion: 'Nuevo usuario',
      children: [
        DemoTable(
          titulo: 'Usuarios',
          encabezados: const ['Nombre', 'Correo', 'Rol', 'Permisos', 'Estado'],
          filas: const [
            ['Usuario 1', '[correo]', 'Administrador', 'Todos', 'Activo'],
            ['Usuario 2', '[correo]', 'Vendedor', 'Ventas, clientes', 'Activo'],
            ['Usuario 3', '[correo]', 'Almacenero', 'Inventario', 'Inactivo'],
          ],
          estados: const ['Activo', 'Activo', 'Inactivo'],
        ),
      ],
    );
  }
}
