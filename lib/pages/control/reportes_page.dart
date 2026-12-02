import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class ReportesPage extends StatelessWidget {
  const ReportesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Reportes',
      subtitulo: 'Indicadores del negocio',
      accion: 'Exportar PDF',
      children: [
        const DemoKpis(
          items: [
            ('Ventas del mes', 'S/ 28,900', '412 ventas'),
            ('Compras del mes', 'S/ 12,300', '24 órdenes'),
            ('Margen bruto', '31 %', 'este mes'),
            ('Rotación', '4.2', 'veces'),
          ],
        ),
        const SizedBox(height: 16),
        DemoBarChart(
          titulo: 'Ventas por mes',
          datos: const [
            ('Jun', 190),
            ('Jul', 245),
            ('Ago', 220),
            ('Set', 270),
            ('Oct', 300),
            ('Nov', 330),
          ],
        ),
        const SizedBox(height: 16),
        const DemoTable(
          titulo: 'Productos más vendidos',
          encabezados: [
            'Producto',
            'Categoría',
            'Unidades',
            'Ingresos',
            'Rotación',
          ],
          filas: [
            ['Arroz 5 kg', 'Abarrotes', '180', 'S/ 4,050', 'Alta'],
            ['Leche 400 g', 'Lácteos', '420', 'S/ 1,764', 'Alta'],
            ['Aceite 1 L', 'Abarrotes', '150', 'S/ 1,470', 'Alta'],
          ],
          estados: ['Alta', 'Alta', 'Alta'],
        ),
      ],
    );
  }
}
