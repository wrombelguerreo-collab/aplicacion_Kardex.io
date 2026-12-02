import 'package:flutter/material.dart';
import 'package:widgets/style/responsive_styles.dart';
import 'package:widgets/style/style.dart';

class PaginaScroll extends StatelessWidget {
  final String? titulo;
  final List<Widget> children;

  const PaginaScroll({super.key, this.titulo, required this.children});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: RStyles.paddingPagina(context),
      children: [
        if (titulo != null) ...[
          Text(titulo!, style: AppStyles.tituloPagina),
          const SizedBox(height: 16),
        ],
        ...children,
      ],
    );
  }
}
