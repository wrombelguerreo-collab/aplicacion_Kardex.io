import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/style/estado_stock_style.dart';
import 'package:widgets/utils/formato.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/barra_progreso.dart';
import 'package:widgets/widgets/atoms/status_badge.dart';
import 'package:widgets/widgets/molecules/dato_fila.dart';
import 'package:widgets/widgets/molecules/titulo_con_subtitulo.dart';

class ExistenciaCard extends StatelessWidget {
  final Producto producto;

  const ExistenciaCard({super.key, required this.producto});

  static const double _altura = 228;

  @override
  Widget build(BuildContext context) {
    final double escala = MediaQuery.textScalerOf(context).scale(1);

    return SizedBox(
      height: _altura * escala,
      child: AppCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatusBadge(producto.estado),
            const SizedBox(height: 10),
            TituloConSubtitulo(
              titulo: producto.nombre,
              subtitulo: '${producto.sku} · ${producto.categoria}',
              lineasTitulo: 2,
            ),
            const Spacer(),
            const SizedBox(height: 10),
            BarraProgreso(valor: producto.nivel, color: producto.estado.color),
            const SizedBox(height: 10),
            DatoFila(
              'Stock',
              '${formatoEntero(producto.stock)} / ${formatoEntero(producto.minimo)}',
            ),
            const SizedBox(height: 6),
            DatoFila('Valor', formatoMoneda(producto.valor)),
            const SizedBox(height: 6),
            DatoFila('Almacén', producto.almacen),
          ],
        ),
      ),
    );
  }
}
