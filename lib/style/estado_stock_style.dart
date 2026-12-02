import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/style/style.dart';

extension EstadoStockStyle on EstadoStock {
  Color get color => switch (this) {
    EstadoStock.saludable => AppColors.ok,
    EstadoStock.bajo => AppColors.alerta,
    EstadoStock.critico || EstadoStock.agotado => AppColors.peligro,
  };

  String get texto => switch (this) {
    EstadoStock.saludable => 'Saludable',
    EstadoStock.bajo => 'Bajo',
    EstadoStock.critico => 'Crítico',
    EstadoStock.agotado => 'Agotado',
  };
}
