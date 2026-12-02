import 'package:flutter/material.dart';
import 'package:widgets/style/responsive.dart';

class AppGrid<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(T item) itemBuilder;

  const AppGrid({super.key, required this.items, required this.itemBuilder});

  @override
  Widget build(BuildContext context) {
    final columnas = Responsive.valor(
      context,
      movil: 2,
      tablet: 3,
      laptop: 4,
      pc: 5,
    );
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnas,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => itemBuilder(items[i]),
    );
  }
}
