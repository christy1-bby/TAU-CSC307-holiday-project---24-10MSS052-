enum UnitCategory { temperature, length, weight }

const Map<UnitCategory, List<String>> unitsByCategory = {
  UnitCategory.temperature: ['°C', '°F', 'K'],
  UnitCategory.length: ['m', 'ft', 'cm'],
  UnitCategory.weight: ['kg', 'lb', 'g'],
};

const Map<String, double> _toMeters = {'m': 1.0, 'ft': 0.3048, 'cm': 0.01};
const Map<String, double> _toKilograms = {
  'kg': 1.0,
  'lb': 0.45359237,
  'g': 0.001,
};

/// Converts [value] from one unit to another in the same category.
double convert(UnitCategory category, String from, String to, double value) {
  switch (category) {
    case UnitCategory.temperature:
      return _convertTemperature(from, to, value);
    case UnitCategory.length:
      return value * _toMeters[from]! / _toMeters[to]!;
    case UnitCategory.weight:
      return value * _toKilograms[from]! / _toKilograms[to]!;
  }
}

double _convertTemperature(String from, String to, double value) {
  double celsius;
  switch (from) {
    case '°C':
      celsius = value;
      break;
    case '°F':
      celsius = (value - 32) * 5 / 9;
      break;
    default: // Kelvin
      celsius = value - 273.15;
  }
  switch (to) {
    case '°C':
      return celsius;
    case '°F':
      return celsius * 9 / 5 + 32;
    default: // Kelvin
      return celsius + 273.15;
  }
}

/// Shows up to 4 decimal places and removes trailing zeros.
String formatNumber(double value) {
  var text = value.toStringAsFixed(4);
  if (text.contains('.')) {
    text = text.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
  if (text == '-0') text = '0';
  return text;
}
