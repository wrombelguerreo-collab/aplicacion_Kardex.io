import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class MiPerfilPage extends StatelessWidget {
  const MiPerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Mi perfil',
      subtitulo: 'Tus datos personales',
      accion: 'Guardar cambios',
      children: [
        DemoFormCard(
          titulo: 'Información personal',
          fields: const [
            ('Nombres', '[Tus nombres]'),
            ('Apellidos', '[Tus apellidos]'),
            ('Correo', '[correo]'),
            ('Teléfono', '[teléfono]'),
            ('Rol', 'Administrador'),
            ('Usuario', '[usuario]'),
          ],
        ),
      ],
    );
  }
}
