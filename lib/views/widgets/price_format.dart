/// Format harga tiket: 15000 -> "Rp 15.000", 0 -> "Gratis".
String formatRupiah(int value) {
  if (value <= 0) return 'Gratis';
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final fromEnd = digits.length - i;
    buffer.write(digits[i]);
    if (fromEnd > 1 && fromEnd % 3 == 1) buffer.write('.');
  }
  return 'Rp $buffer';
}
