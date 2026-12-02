import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/style/estado_stock_style.dart';

class StatusBadge extends StatelessWidget {
  final EstadoStock estado;
  const StatusBadge(this.estado, {super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = estado.color;
    final String texto = estado.texto;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            texto,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
