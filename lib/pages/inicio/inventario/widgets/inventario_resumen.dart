import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/utils/formato.dart';
import 'package:widgets/widgets/molecules/kpi_card.dart';

class InventarioResumen extends StatelessWidget {
  final double valorTotal;
  final int unidades;
  final int porReponer;
  final int agotados;

  const InventarioResumen({
    super.key,
    required this.valorTotal,
    required this.unidades,
    required this.porReponer,
    required this.agotados,
  });

  static const double _hueco = 12;

  @override
  Widget build(BuildContext context) {
    final List<Widget> tarjetas = [
      KpiCard(
        etiqueta: 'Valor',
        valor: formatoMoneda(valorTotal),
        detalle: 'en inventario',
      ),
      KpiCard(
        etiqueta: 'Unidades',
        valor: formatoEntero(unidades),
        detalle: 'en stock',
      ),
      KpiCard(
        etiqueta: 'Por reponer',
        valor: '$porReponer',
        detalle: 'stock bajo o crítico',
        colorValor: porReponer > 0 ? AppColors.alerta : null,
      ),
      KpiCard(
        etiqueta: 'Agotados',
        valor: '$agotados',
        detalle: 'sin unidades',
        colorValor: agotados > 0 ? AppColors.peligro : null,
      ),
    ];

    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth >= 640) return _fila(tarjetas);

        return Column(
          children: [
            _fila(tarjetas.sublist(0, 2)),
            const SizedBox(height: _hueco),
            _fila(tarjetas.sublist(2)),
          ],
        );
      },
    );
  }

  Widget _fila(List<Widget> items) {
    return Row(
      children: [
        for (int i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: _hueco),
          Expanded(child: items[i]),
        ],
      ],
    );
  }
}
