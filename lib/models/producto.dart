enum EstadoStock { saludable, bajo, critico, agotado }

enum FiltroStock {
  todos('Todos'),
  saludable('Saludable'),
  bajo('Stock bajo'),
  agotados('Agotados');

  final String etiqueta;
  const FiltroStock(this.etiqueta);

  /// ¿Un producto con este estado entra en este filtro?
  /// "Stock bajo" incluye también los críticos.
  bool acepta(EstadoStock e) => switch (this) {
    FiltroStock.todos => true,
    FiltroStock.saludable => e == EstadoStock.saludable,
    FiltroStock.bajo => e == EstadoStock.bajo || e == EstadoStock.critico,
    FiltroStock.agotados => e == EstadoStock.agotado,
  };
}

class Producto {
  final String nombre;
  final String sku;
  final String categoria;
  final String almacen;
  final int stock;
  final int minimo;
  final double precio;

  const Producto({
    required this.nombre,
    required this.sku,
    required this.categoria,
    required this.almacen,
    required this.stock,
    required this.minimo,
    required this.precio,
  });

  EstadoStock get estado {
    if (stock == 0) return EstadoStock.agotado;
    if (stock < minimo * 0.4) return EstadoStock.critico;
    if (stock < minimo) return EstadoStock.bajo;
    return EstadoStock.saludable;
  }

  /// Dinero que hay en stock de este producto.
  double get valor => stock * precio;

  /// Cuánto falta para llegar al nivel objetivo (2 × mínimo). 0 si ya lo alcanzó.
  int get reposicionSugerida {
    final int falta = minimo * 2 - stock;
    return falta > 0 ? falta : 0;
  }

  /// Nivel de stock de 0 a 1 respecto al objetivo (2 × mínimo).
  double get nivel {
    if (minimo == 0) return 1;
    return (stock / (minimo * 2)).clamp(0.0, 1.0).toDouble();
  }

  /// ¿El texto buscado coincide con el nombre o el SKU?
  bool coincideConTexto(String texto) {
    final String q = texto.trim().toLowerCase();
    return q.isEmpty ||
        nombre.toLowerCase().contains(q) ||
        sku.toLowerCase().contains(q);
  }
}
