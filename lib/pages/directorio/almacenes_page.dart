import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class AlmacenesPage extends StatelessWidget {
  const AlmacenesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Almacenes',
      subtitulo: 'Locales y depósitos',
      accion: 'Nuevo almacén',
      children: [
        const DemoKpis(
          items: [
            ('Almacenes', '3', 'registrados'),
            ('Unidades', '3,420', 'en total'),
            ('Traslados', '11', 'este mes'),
            ('Activos', '2', 'en uso'),
          ],
        ),
        const SizedBox(height: 16),
        const DemoTable(
          titulo: 'Lista de almacenes',
          encabezados: [
            'Nombre',
            'Ubicación',
            'Responsable',
            'Unidades',
            'Estado',
          ],
          filas: [
            ['Principal', '[dirección]', 'Usuario 1', '2,610', 'Activo'],
            ['Tienda', '[dirección]', 'Usuario 2', '810', 'Activo'],
            ['Depósito 2', '[dirección]', 'Usuario 3', '0', 'Inactivo'],
          ],
          estados: ['Activo', 'Activo', 'Inactivo'],
        ),
      ],
    );
  }
}
