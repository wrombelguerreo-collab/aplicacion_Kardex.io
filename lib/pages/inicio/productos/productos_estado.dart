import 'package:flutter/foundation.dart';
import 'package:widgets/data/productos_demo.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';

class ProductosEstado extends ChangeNotifier {
  String _query = '';
  FiltroStock _filtro = FiltroStock.todos;
  TipoVista _vista = TipoVista.lista;

  String get query => _query;
  FiltroStock get filtro => _filtro;
  TipoVista get vista => _vista;
  int get total => productosDemo.length;

  void buscar(String v) {
    _query = v;
    notifyListeners();
  }

  void filtrar(FiltroStock f) {
    _filtro = f;
    notifyListeners();
  }

  void cambiarVista(TipoVista v) {
    _vista = v;
    notifyListeners();
  }

  List<Producto> get visibles => productosDemo
      .where((p) => p.coincideConTexto(_query) && _filtro.acepta(p.estado))
      .toList();
}

final productosEstado = ProductosEstado();
