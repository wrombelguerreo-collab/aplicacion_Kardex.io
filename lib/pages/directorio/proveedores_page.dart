import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class ProveedoresPage extends StatelessWidget {
  const ProveedoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoPage(
      titulo: 'Proveedores',
      subtitulo: 'Contactos de abastecimiento',
      accion: 'Nuevo proveedor',
      children: [
        DemoTable(
          titulo: 'Lista de proveedores',
          encabezados: ['Nombre', 'Contacto', 'Teléfono', 'Rubro', 'Estado'],
          filas: [
            ['Proveedor A', 'Contacto 1', '[teléfono]', 'Abarrotes', 'Activo'],
            ['Proveedor B', 'Contacto 2', '[teléfono]', 'Lácteos', 'Activo'],
            ['Proveedor C', 'Contacto 3', '[teléfono]', 'Limpieza', 'Activo'],
            ['Proveedor D', 'Contacto 4', '[teléfono]', 'Snacks', 'Inactivo'],
          ],
          estados: ['Activo', 'Activo', 'Activo', 'Inactivo'],
        ),
      ],
    );
  }
}
