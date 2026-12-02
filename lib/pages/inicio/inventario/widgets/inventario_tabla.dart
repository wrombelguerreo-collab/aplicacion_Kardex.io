import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/style/estado_stock_style.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/utils/formato.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/barra_progreso.dart';
import 'package:widgets/widgets/atoms/divisor.dart';
import 'package:widgets/widgets/atoms/status_badge.dart';
import 'package:widgets/widgets/molecules/fila_tabla.dart';
import 'package:widgets/widgets/molecules/titulo_con_subtitulo.dart';

class InventarioTabla extends StatelessWidget {
  final List<Producto> productos;

  const InventarioTabla({super.key, required this.productos});

  static const List<ColumnaTabla> _columnas = [
    ColumnaTabla(flex: 4), // Producto
    ColumnaTabla(flex: 3), // Almacén
    ColumnaTabla(flex: 4), // Stock / mínimo
    ColumnaTabla(flex: 3, alineacion: Alignment.centerRight), // Valor
    ColumnaTabla(ancho: 104), // Estado
    ColumnaTabla(ancho: 32, alineacion: Alignment.center), // Acciones
  ];

  static TextStyle get _encabezado => TextStyle(
    color: AppColors.gris,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get _celda =>
      TextStyle(color: AppColors.arena, fontSize: 14);

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: AppColors.grafito.withValues(alpha: 0.3),
              child: FilaTabla(
                columnas: _columnas,
                celdas: [
                  Text('Producto', style: _encabezado),
                  Text('Almacén', style: _encabezado),
                  Text('Stock / mínimo', style: _encabezado),
                  Text('Valor', style: _encabezado),
                  Text('Estado', style: _encabezado),
                  SizedBox.shrink(),
                ],
              ),
            ),
            for (final p in productos) ...[
              const Divisor(),
              FilaTabla(
                columnas: _columnas,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                celdas: [
                  TituloConSubtitulo(titulo: p.nombre, subtitulo: p.sku),
                  Text(
                    p.almacen,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _celda,
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 200),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '${formatoEntero(p.stock)} / ${formatoEntero(p.minimo)}',
                          style: _celda,
                        ),
                        const SizedBox(height: 6),
                        BarraProgreso(valor: p.nivel, color: p.estado.color),
                      ],
                    ),
                  ),
                  Text(
                    formatoMoneda(p.valor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _celda.copyWith(fontWeight: FontWeight.w600),
                  ),
                  StatusBadge(p.estado),
                  Icon(Icons.more_horiz, size: 20, color: AppColors.gris),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
