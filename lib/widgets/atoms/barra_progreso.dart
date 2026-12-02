import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class BarraProgreso extends StatelessWidget {
  /// De 0 a 1.
  final double valor;
  final Color color;
  final double alto;

  const BarraProgreso({
    super.key,
    required this.valor,
    required this.color,
    this.alto = 6,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(alto / 2),
      child: Container(
        height: alto,
        color: AppColors.grafito,
        alignment: Alignment.centerLeft,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: valor.clamp(0.0, 1.0).toDouble()),
          duration: const Duration(milliseconds: 400),
          curve: NavAnim.curve,
          builder: (context, v, _) => FractionallySizedBox(
            widthFactor: v,
            child: Container(color: color),
          ),
        ),
      ),
    );
  }
}
