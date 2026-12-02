import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class PlanPage extends StatelessWidget {
  const PlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Plan y facturación',
      subtitulo: 'Tu suscripción y pagos',
      accion: 'Cambiar plan',
      children: [
        const DemoKpis(
          items: [
            ('Plan actual', '[Plan]', 'activo'),
            ('Pago mensual', '[precio]', 'por mes'),
            ('Próximo cobro', '[fecha]', 'automático'),
            ('Usuarios', '3', 'en uso'),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Historial de pagos',
          encabezados: const ['Recibo', 'Periodo', 'Fecha', 'Monto', 'Estado'],
          filas: const [
            ['R-003', 'Noviembre', '01/11/2026', '[monto]', 'Pagado'],
            ['R-002', 'Octubre', '01/10/2026', '[monto]', 'Pagado'],
            ['R-001', 'Septiembre', '01/09/2026', '[monto]', 'Pagado'],
          ],
          estados: const ['Pagado', 'Pagado', 'Pagado'],
        ),
      ],
    );
  }
}
