void main() {
  final value = -20;

  if (value.isNegative) {
    print('É negativo: $value');
  }

  final valueDouble = 10.65;
  print(valueDouble.round()); // Arredondar valor para int
  print(valueDouble.roundToDouble()); // Arredondar valor para double

  //? Converter String para número;
  final valueString = '30';
  // Tem que usar com cuidado pois caso não conseguir converter gera erro
  final valueIntParse = int.parse(valueString);
  final valueIntTryParse = int.tryParse(valueString); // Se não conseguir converter retorna null
  print('Parse: $valueIntParse - TryParse: $valueIntTryParse');

  final priceTShirt = 30.2345;
  print(priceTShirt.toStringAsFixed(2));
}
