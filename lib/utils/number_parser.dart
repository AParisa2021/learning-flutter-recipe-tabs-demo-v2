double parseNumber(String input) {
  return double.tryParse(input.replaceAll(',', '.')) ?? 0;
}