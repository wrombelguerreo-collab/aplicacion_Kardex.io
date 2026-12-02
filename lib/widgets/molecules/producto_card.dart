import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/divisor.dart';
import 'package:widgets/widgets/atoms/status_badge.dart';
import 'package:widgets/widgets/molecules/dato_fila.dart';
import 'package:widgets/widgets/molecules/dato_vertical.dart';
import 'package:widgets/widgets/molecules/titulo_con_subtitulo.dart';

class ProductoCard extends StatelessWidget {
  final Producto producto;
  final bool compacta;
  static const double _alturaCompacta = 224;
  const ProductoCard({
    super.key,
    required this.producto,
    this.compacta = false,
  });

  String get _subtitulo => '${producto.sku} · ${producto.categoria}';
  String get _stock => '${producto.stock} / ${producto.minimo}';
  String get _precio => 'S/ ${producto.precio.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final double escala = MediaQuery.textScalerOf(context).scale(1);

    return SizedBox(
      height: compacta ? _alturaCompacta * escala : null,
      child: AppCard(
        padding: EdgeInsets.all(compacta ? 14 : 16),
        child: compacta ? _compacta() : _normal(),
      ),
    );
  }

  Widget _normal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TituloConSubtitulo(
                titulo: producto.nombre,
                subtitulo: _subtitulo,
              ),
            ),
            const SizedBox(width: 8),
            StatusBadge(producto.estado),
          ],
        ),
        const SizedBox(height: 12),
        const Divisor(),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: DatoVertical('Stock', _stock)),
            Expanded(child: DatoVertical('Precio', _precio)),
            Expanded(child: DatoVertical('Almacén', producto.almacen)),
          ],
        ),
      ],
    );
  }

  Widget _compacta() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatusBadge(producto.estado),
        const SizedBox(height: 10),
        TituloConSubtitulo(
          titulo: producto.nombre,
          subtitulo: _subtitulo,
          lineasTitulo: 2,
        ),
        const Spacer(),
        const SizedBox(height: 10),
        const Divisor(),
        const SizedBox(height: 10),
        DatoFila('Stock', _stock),
        const SizedBox(height: 6),
        DatoFila('Precio', _precio),
        const SizedBox(height: 6),
        DatoFila('Almacén', producto.almacen),
      ],
    );
  }
}
