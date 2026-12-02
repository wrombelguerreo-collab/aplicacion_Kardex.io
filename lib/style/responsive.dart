import 'package:flutter/material.dart';

enum Dispositivo { movil, tablet, laptop, pc }

class Breakpoints {
  static const double tablet = 600;
  static const double laptop = 1024;
  static const double pc = 1440;
}

class Responsive {
  static Dispositivo de(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;
    if (ancho >= Breakpoints.pc) return Dispositivo.pc;
    if (ancho >= Breakpoints.laptop) return Dispositivo.laptop;
    if (ancho >= Breakpoints.tablet) return Dispositivo.tablet;
    return Dispositivo.movil;
  }

  static T valor<T>(
    BuildContext context, {
    required T movil,
    T? tablet,
    T? laptop,
    T? pc,
  }) {
    switch (de(context)) {
      case Dispositivo.pc:
        return pc ?? laptop ?? tablet ?? movil;
      case Dispositivo.laptop:
        return laptop ?? tablet ?? movil;
      case Dispositivo.tablet:
        return tablet ?? movil;
      case Dispositivo.movil:
        return movil;
    }
  }
}
