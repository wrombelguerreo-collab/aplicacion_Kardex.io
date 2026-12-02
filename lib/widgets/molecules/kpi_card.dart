import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_card.dart';

class KpiCard extends StatelessWidget {
  final String etiqueta;
  final String valor;
  final String? detalle;
  final Color? colorValor;

  const KpiCard({
    super.key,
    required this.etiqueta,
    required this.valor,
    this.detalle,
    this.colorValor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                etiqueta,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyles.textoSecundario,
              ),
              const SizedBox(height: 6),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    valor,
                    style: AppStyles.valorKpi.copyWith(color: colorValor),
                  ),
                ),
              ),
              if (detalle != null) ...[
                const SizedBox(height: 2),
                Text(
                  detalle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.textoSecundario,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
