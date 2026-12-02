import 'package:flutter/material.dart';
import 'responsive.dart';
import 'style.dart';

class RStyles {
  static int columnasKpi(BuildContext c) =>
      Responsive.valor(c, movil: 1, tablet: 2, laptop: 4, pc: 4);
  static double alturaKpi(BuildContext c) =>
      Responsive.valor(c, movil: 112, tablet: 112, laptop: 112, pc: 112);
  static double anchoBuscadorTabla(BuildContext c) => Responsive.valor(
    c,
    movil: double.infinity,
    tablet: 220,
    laptop: 240,
    pc: 240,
  );
  static double textoBoton(BuildContext c) =>
      Responsive.valor(c, movil: 11, tablet: 16.0, laptop: 18, pc: 20);
  static double iconoNavbar(BuildContext c) =>
      Responsive.valor(c, movil: 20, tablet: 26, laptop: 24, pc: 24);
  static double textoNavbar(BuildContext c) =>
      Responsive.valor(c, movil: 11.0, tablet: 12.0, laptop: 12.0, pc: 12.0);

  static EdgeInsets margenNavbar(BuildContext c) => Responsive.valor(
    c,
    movil: const EdgeInsets.fromLTRB(20, 0, 20, 24),
    laptop: const EdgeInsets.fromLTRB(60, 0, 60, 28),
    tablet: const EdgeInsets.fromLTRB(0, 0, 0, 32),
  );
  static EdgeInsets paddingPagina(BuildContext context) =>
      Responsive.valor<EdgeInsets>(
        context,
        movil: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        tablet: const EdgeInsets.fromLTRB(24, 24, 24, 105),
        laptop: const EdgeInsets.fromLTRB(24, 24, 24, 24),
        pc: const EdgeInsets.fromLTRB(32, 32, 32, 32),
      );

  static double anchoMaxNavbar(BuildContext c) => Responsive.valor(
    c,
    movil: double.infinity,
    tablet: 520.0,
    laptop: 420.0,
    pc: 400.0,
  );
  static ButtonStyle boton(BuildContext c) => AppStyles.boton.copyWith(
    padding: WidgetStatePropertyAll(
      Responsive.valor(
        c,
        movil: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        tablet: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        laptop: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
      ),
    ),
  );
}
