import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class SeguridadPage extends StatelessWidget {
  const SeguridadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Seguridad',
      subtitulo: 'Protege tu cuenta',
      accion: 'Actualizar contraseña',
      children: [
        DemoTable(
          titulo: 'Sesiones recientes',
          encabezados: const [
            'Dispositivo',
            'Sistema',
            'Ubicación',
            'Último acceso',
            'Estado',
          ],
          filas: const [
            ['PC de tienda', 'Windows', 'Piura', 'Hoy 22:40', 'Activa'],
            ['Celular', 'Android', 'Piura', '28/11 19:02', 'Cerrada'],
          ],
          estados: const ['Activa', 'Cerrada'],
        ),
        const SizedBox(height: 16),
        const DemoFormCard(
          titulo: 'Cambiar contraseña',
          fields: [
            ('Contraseña actual', '********'),
            ('Nueva contraseña', '********'),
            ('Confirmar contraseña', '********'),
            ('Verificación en dos pasos', 'Desactivada'),
          ],
        ),
      ],
    );
  }
}
