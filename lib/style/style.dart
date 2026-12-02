import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

enum AppThemeMode { oscuro, claro }

final GlobalKey claveCapturaTema = GlobalKey();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppThemeController extends ChangeNotifier {
  AppThemeMode _mode = AppThemeMode.oscuro;

  AppThemeMode get mode => _mode;
  bool get esOscuro => _mode == AppThemeMode.oscuro;
  ThemeMode get themeMode => esOscuro ? ThemeMode.dark : ThemeMode.light;

  Future<void> cambiar(AppThemeMode mode) async {
    if (_mode == mode) return;

    ui.Image? captura;
    final context = claveCapturaTema.currentContext;
    if (context != null) {
      try {
        final renderObject = context.findRenderObject();
        if (renderObject is RenderRepaintBoundary) {
          captura = await renderObject.toImage(pixelRatio: 1.0);
        }
      } on Object {
        captura?.dispose();
        captura = null;
      }
    }

    final overlay = navigatorKey.currentState?.overlay;
    if (captura != null && overlay != null) {
      _mostrarCaptura(overlay, captura);
    } else {
      captura?.dispose();
    }

    _mode = mode;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => _redibujarTodo());
  }

  void _mostrarCaptura(OverlayState overlay, ui.Image captura) {
    final tween = Tween<double>(begin: 1, end: 0);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: IgnorePointer(
          child: TweenAnimationBuilder<double>(
            tween: tween,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOut,
            onEnd: () {
              if (entry.mounted) entry.remove();
              entry.dispose();
              captura.dispose();
            },
            builder: (context, opacity, child) =>
                Opacity(opacity: opacity, child: child),
            child: RawImage(image: captura, fit: BoxFit.fill),
          ),
        ),
      ),
    );
    overlay.insert(entry);
  }

  void _redibujarTodo() {
    void visitar(Element el) {
      el.markNeedsBuild();
      el.visitChildren(visitar);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(visitar);
  }

  void alternar() {
    cambiar(esOscuro ? AppThemeMode.claro : AppThemeMode.oscuro);
  }
}

final appThemeController = AppThemeController();

class AppColors {
  static bool get _oscuro => appThemeController.esOscuro;

  static Color get carbonProfundo =>
      _oscuro ? const Color(0xFF0B0C0D) : const Color(0xFFF3F4F6);
  static Color get carbon =>
      _oscuro ? const Color(0xFF1E2024) : const Color(0xFFFFFFFF);
  static Color get grafito =>
      _oscuro ? const Color(0xFF3D4046) : const Color(0xFFD5D8DE);
  static Color get gris =>
      _oscuro ? const Color(0xFFB0B3B8) : const Color(0xFF696C73);
  static Color get arena =>
      _oscuro ? const Color(0xFFE8DDCF) : const Color(0xFF20242A);
  static Color get blanco => _oscuro ? Colors.white : const Color(0xFF20242A);
  static const Color azulMarca = Color(0xFF8FA7D8);
  static const Color azulGrafico = Color(0xFFB9C8F5);
  static Color get sombra =>
      Colors.black.withValues(alpha: _oscuro ? 0.25 : 0.08);
  static Color get overlay => _oscuro ? Colors.black54 : Colors.black26;

  static const Color ok = Color(0xFF52D69B); // saludable
  static const Color alerta = Color(0xFFF2B24C); // bajo
  static const Color peligro = Color(0xFFFF8A80); // crítico y agotado
}

class AppStyles {
  // Botón: fondo carbón, texto arena, borde gris
  static ButtonStyle get boton => ElevatedButton.styleFrom(
    backgroundColor: AppColors.carbon,
    foregroundColor: AppColors.arena,
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: AppColors.gris, width: 2),
    ),
  );

  static ButtonStyle get botonNavbar => TextButton.styleFrom(
    foregroundColor: AppColors.arena,
    padding: const EdgeInsets.symmetric(vertical: 8),
    minimumSize: const Size(0, 60),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(21)),
  );

  // Textos
  static TextStyle get tituloDialogo =>
      TextStyle(fontSize: 16, color: AppColors.arena);
  static TextStyle get textoDialogo => TextStyle(color: AppColors.gris);
  static const TextStyle textoboton = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
  );
  static TextStyle get tituloPagina => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.arena,
  );

  static ButtonStyle botonNavbarEstado(bool activo) {
    return botonNavbar.copyWith(
      backgroundColor: WidgetStatePropertyAll(
        activo ? AppColors.grafito : Colors.transparent,
      ),
    );
  }

  static const TextStyle textoNavbar = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );

  // Diálogo: fondo carbón con borde grafito
  static RoundedRectangleBorder get formaDialogo => RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: BorderSide(color: AppColors.grafito, width: 1),
  );

  static BoxDecoration get barraNavbar => BoxDecoration(
    color: AppColors.carbon,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: AppColors.sombra,
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static const EdgeInsets margenNavbar = EdgeInsets.fromLTRB(20, 0, 20, 24);
  static const EdgeInsets paddingNavbar = EdgeInsets.symmetric(
    vertical: 4,
    horizontal: 4,
  );
  static const EdgeInsets margenSidebar = EdgeInsets.all(16);
  static const EdgeInsets paddingSidebar = EdgeInsets.all(8);
  static BoxDecoration get card => BoxDecoration(
    color: AppColors.carbon,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.grafito),
  );

  //estilos para los productos de prueba
  static InputDecoration buscador(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: AppColors.gris),
    prefixIcon: Icon(Icons.search, color: AppColors.gris),
    filled: true,
    fillColor: AppColors.carbon,
    contentPadding: const EdgeInsets.symmetric(vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: AppColors.grafito),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: AppColors.grafito),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: AppColors.arena, width: 1.5),
    ),
  );

  static TextStyle get tituloItem => TextStyle(
    color: AppColors.arena,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get textoSecundario =>
      TextStyle(color: AppColors.gris, fontSize: 12);

  static TextStyle get valorDato => TextStyle(
    color: AppColors.arena,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static TextStyle get valorKpi => TextStyle(
    color: AppColors.arena,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
}

// estilos de animacion del navbar

class NavAnim {
  static const Duration duracion = Duration(milliseconds: 150);
  static const Curve curve = Curves.easeOut;
  static const double activo = 1.2;
  static const double hover = 1.3;
  static const double inactivo = 0.8;

  static double escala({required bool esActivo, required bool esHover}) {
    if (esHover) return hover;
    if (esActivo) return activo;
    return inactivo;
  }

  static const double listaActivo = 1.1;
  static const double listaHover = 1.15;
  static const double listaInactivo = 0.95;

  static double escalaLista({required bool esActivo, required bool esHover}) {
    if (esHover) return listaHover;
    return esActivo ? listaActivo : listaInactivo;
  }
}

//
