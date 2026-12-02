import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class AuditoriaPage extends StatelessWidget {
  const AuditoriaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Auditoría',
      subtitulo: 'Actividad de los usuarios',
      accion: 'Exportar registro',
      children: [
        DemoTable(
          titulo: 'Registro de actividad',
          encabezados: const [
            'Usuario',
            'Acción',
            'Módulo',
            'Fecha y hora',
            'Resultado',
          ],
          filas: const [
            [
              'Usuario 1',
              'Creó producto',
              'Productos',
              '30/11 10:24',
              'Correcto',
            ],
            [
              'Usuario 2',
              'Registró venta',
              'Ventas',
              '30/11 09:58',
              'Correcto',
            ],
            [
              'Usuario 3',
              'Modificó stock',
              'Inventario',
              '29/11 18:10',
              'Ajuste',
            ],
            ['Usuario 2', 'Anuló venta', 'Ventas', '29/11 16:45', 'Anulada'],
          ],
          estados: const ['Correcto', 'Correcto', 'Ajuste', 'Anulada'],
        ),
      ],
    );
  }
}
