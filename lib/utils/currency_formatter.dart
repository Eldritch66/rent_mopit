class CurrencyFormatter {
  static String toRupiah(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    int count = 0;

    for (int i = str.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
      count++;
    }

    return 'Rp ${buffer.toString().split('').reversed.join('')}';
  }
}
