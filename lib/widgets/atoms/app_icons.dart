import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:widgets/style/style.dart';

class AppIcons {
  static const String iconsax = 'assets/icons/house-line-svgrepo-com.svg';
  static const String profile = 'assets/icons/profile-svgrepo-com.svg';
  static const String carrito = 'assets/icons/carrito-de-compra-anadir.svg';
  static const String inventario = 'assets/icons/alt-de-inventario.svg';
  static const String directorio = 'assets/icons/directorio.svg';
  static const String inventarioCaja = 'assets/icons/inventario-caja.svg';
  static const String control = 'assets/icons/control.svg';
  static const String ajustes = 'assets/icons/ajustes.svg';
  static const String grid = 'assets/icons/grid.svg';
  static const String sol =
      'assets/icons/vecteezy_sun-icon-simple-design_4994265.svg';
  static const String luna = 'assets/icons/luna.svg';
  static const String logoParaTemaOscuro = 'assets/kardex-io-logo-claro.png';
  static const String logoParaTemaClaro = 'assets/kardex-io-logo.png';
  // static const String guardar = 'assets/icons/guardar.svg';
  // Páginas
  static const String panel = 'assets/icons/chart-waterfall-svgrepo-com.svg';
  static const String movimientos =
      'assets/icons/switch-horizontal-svgrepo-com.svg';
  static const String ventas = 'assets/icons/receipt-alt-2-svgrepo-com.svg';
  static const String proveedores = 'assets/icons/truck-svgrepo-com.svg';
  static const String clientes = 'assets/icons/users-svgrepo-com.svg';
  static const String almacenes = 'assets/icons/buildings-svgrepo-com.svg';
  static const String conteos = 'assets/icons/table-list-svgrepo-com.svg';
  static const String lotes = 'assets/icons/calendar-alt-svgrepo-com.svg';
  static const String reportes = 'assets/icons/poll-people-svgrepo-com.svg';
  static const String auditoria = 'assets/icons/file-check-alt-svgrepo-com.svg';
  static const String usuarios = 'assets/icons/user-plus-alt-1-svgrepo-com.svg';
  static const String negocio = 'assets/icons/house-line-svgrepo-com.svg';
  static const String plan = 'assets/icons/shield-dollar-svgrepo-com.svg';

  // Acciones (para botones dentro de las páginas)
  static const String agregar = 'assets/icons/circle-plus-svgrepo-com.svg';
  static const String quitar = 'assets/icons/circle-minus-svgrepo-com.svg';
  static const String filtro = 'assets/icons/filter-svgrepo-com.svg';
  static const String notificaciones = 'assets/icons/bell-svgrepo-com.svg';
  static const String eliminar = 'assets/icons/trash-svgrepo-com.svg';
  static const String cerrar = 'assets/icons/xmark-svgrepo-com.svg';
  static const String desactivarUsuario =
      'assets/icons/user-xmark-alt-1-svgrepo-com.svg';
  static const String chevron = 'assets/icons/chevron.svg';
}

class AppIconStyle {
  static const double tamano = 24;
  static Color get color => AppColors.arena;
}

class AppIcon extends StatelessWidget {
  final String ruta;
  final double? tamano;
  final Color? color;

  const AppIcon(this.ruta, {super.key, this.tamano, this.color});
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      ruta,
      width: tamano ?? AppIconStyle.tamano,
      height: tamano ?? AppIconStyle.tamano,
      colorFilter: ColorFilter.mode(
        color ?? AppIconStyle.color,
        BlendMode.srcIn,
      ),
    );
  }
}
