import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoPage(
      titulo: 'Clientes',
      subtitulo: 'Cartera de clientes',
      accion: 'Nuevo cliente',
      children: [
        DemoTable(
          titulo: 'Lista de clientes',
          encabezados: ['Nombre', 'Tipo', 'Teléfono', 'Compras', 'Estado'],
          filas: [
            ['Cliente 1', 'Persona', '[teléfono]', '12', 'Activo'],
            ['Cliente 2', 'Persona', '[teléfono]', '5', 'Activo'],
            ['Cliente 3', 'Empresa', '[teléfono]', '21', 'Activo'],
            ['Cliente 4', 'Persona', '[teléfono]', '1', 'Inactivo'],
          ],
          estados: ['Activo', 'Activo', 'Activo', 'Inactivo'],
        ),
      ],
    );
  }
}
