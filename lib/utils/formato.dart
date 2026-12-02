String _miles(String digitos) {
  final StringBuffer b = StringBuffer();
  for (int i = 0; i < digitos.length; i++) {
    if (i > 0 && (digitos.length - i) % 3 == 0) b.write(',');
    b.write(digitos[i]);
  }
  return b.toString();
}

/// 2505 -> "2,505"
String formatoEntero(int n) => _miles(n.toString());

/// 47157.1 -> "S/ 47,157.10"
String formatoMoneda(double v) {
  final List<String> partes = v.toStringAsFixed(2).split('.');
  return 'S/ ${_miles(partes[0])}.${partes[1]}';
}
