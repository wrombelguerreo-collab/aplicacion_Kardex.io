import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class Buscador extends StatefulWidget {
  final String hint;
  final String valorInicial;
  final ValueChanged<String> onChanged;

  const Buscador({
    super.key,
    this.hint = 'Buscar',
    this.valorInicial = '',
    required this.onChanged,
  });

  @override
  State<Buscador> createState() => _BuscadorState();
}

class _BuscadorState extends State<Buscador> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.valorInicial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      style: TextStyle(color: AppColors.arena),
      cursorColor: AppColors.arena,
      decoration: AppStyles.buscador(widget.hint),
      onChanged: widget.onChanged,
    );
  }
}
