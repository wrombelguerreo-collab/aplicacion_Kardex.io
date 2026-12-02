import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class ConteosPage extends StatelessWidget {
  const ConteosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Conteos físicos',
      subtitulo: 'Compara el stock real con el sistema',
      accion: 'Iniciar conteo',
      children: [
        DemoTable(
          titulo: 'Conteos registrados',
          encabezados: const [
            'Conteo',
            'Almacén',
            'Fecha',
            'Diferencia',
            'Estado',
          ],
          filas: const [
            ['CF-008', 'Principal', '30/11/2026', '-', 'En proceso'],
            ['CF-007', 'Tienda', '15/11/2026', '0 und', 'Conforme'],
            ['CF-006', 'Principal', '31/10/2026', '-5 und', 'Faltante'],
          ],
          estados: const ['En proceso', 'Conforme', 'Faltante'],
        ),
      ],
    );
  }
}
