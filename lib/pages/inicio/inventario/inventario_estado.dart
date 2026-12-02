import 'package:flutter/foundation.dart';
import 'package:widgets/data/productos_demo.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';

class InventarioEstado extends ChangeNotifier {
  String _query = '';
  FiltroStock _filtro = FiltroStock.todos;
  String? _almacen; // null = todos los almacenes
  TipoVista _vista = TipoVista.lista;

  String get query => _query;
  FiltroStock get filtro => _filtro;
  String? get almacen => _almacen;
  TipoVista get vista => _vista;

  void buscar(String v) {
    _query = v;
    notifyListeners();
  }

  void filtrar(FiltroStock f) {
    _filtro = f;
    notifyListeners();
  }

  void elegirAlmacen(String? a) {
    _almacen = a;
    notifyListeners();
  }

  void cambiarVista(TipoVista v) {
    _vista = v;
    notifyListeners();
  }

  /// Nombres de almacén, sin repetir.
  List<String> get almacenes =>
      productosDemo.map((p) => p.almacen).toSet().toList();

  /// Productos del almacén elegido (o todos). Base de los indicadores.
  List<Producto> get _enAlmacen => _almacen == null
      ? productosDemo
      : productosDemo.where((p) => p.almacen == _almacen).toList();

  /// Lo que se muestra en la lista: almacén + texto + estado.
  List<Producto> get visibles => _enAlmacen
      .where((p) => p.coincideConTexto(_query) && _filtro.acepta(p.estado))
      .toList();

  // Indicadores: siguen al almacén elegido, no a la búsqueda ni al estado.
  int get total => _enAlmacen.length;
  double get valorTotal => _enAlmacen.fold(0.0, (s, p) => s + p.valor);
  int get unidades => _enAlmacen.fold(0, (s, p) => s + p.stock);
  int get porReponer =>
      _enAlmacen.where((p) => FiltroStock.bajo.acepta(p.estado)).length;
  int get agotados =>
      _enAlmacen.where((p) => p.estado == EstadoStock.agotado).length;
}

final inventarioEstado = InventarioEstado();
