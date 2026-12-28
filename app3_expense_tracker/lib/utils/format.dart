String formatMoney(double value) {
  final text = '₦${value.abs().toStringAsFixed(2)}';
  return value < 0 ? '-$text' : text;
}

String formatDate(DateTime d) {
  final day = d.day.toString().padLeft(2, '0');
  final month = d.month.toString().padLeft(2, '0');
  return '$day/$month/${d.year}';
}
