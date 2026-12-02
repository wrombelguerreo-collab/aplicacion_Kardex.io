import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/app_theme_toggle.dart';

class ConfiguracionPage extends StatelessWidget {
  const ConfiguracionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appThemeController,
      builder: (context, _) {
        final oscuro = appThemeController.esOscuro;
        return DemoPage(
          titulo: 'Configuración',
          subtitulo: 'Preferencias del sistema',
          accion: 'Guardar cambios',
          children: [
            DemoFormCard(
              titulo: 'General',
              fields: const [
                ('Moneda', 'Soles (S/)'),
                ('Impuesto', 'IGV 18 %'),
                ('Idioma', 'Español'),
                ('Stock mínimo por defecto', '10'),
                ('Formato de fecha', 'dd/mm/aaaa'),
              ],
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tema de la aplicación',
                          style: AppStyles.tituloItem,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          oscuro ? 'Modo oscuro' : 'Modo claro',
                          style: AppStyles.textoSecundario,
                        ),
                      ],
                    ),
                  ),
                  const AppThemeToggle(mostrarEtiqueta: false),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
