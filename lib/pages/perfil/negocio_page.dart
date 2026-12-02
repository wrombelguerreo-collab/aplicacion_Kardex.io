import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class NegocioPage extends StatelessWidget {
  const NegocioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Datos del negocio',
      subtitulo: 'Información para tus comprobantes',
      accion: 'Guardar cambios',
      children: [
        DemoFormCard(
          titulo: 'Empresa',
          fields: const [
            ('Nombre comercial', '[Nombre del negocio]'),
            ('Razón social', '[Razón social]'),
            ('RUC', '[RUC]'),
            ('Teléfono', '[teléfono]'),
            ('Dirección', '[dirección]'),
            ('Ciudad', 'Piura'),
          ],
        ),
      ],
    );
  }
}
