//? Parâmetros

void main() {
  final int number1 = 12;
  final int number2 = 15;
  final double number3 = 23.5;
  final double number4 = 11.2;

  print('A soma de ($number1 + $number2) é: ${someInteger(number1, number2)}');
  print('A soma de ($number3 + $number4) é: ${someDoubleNullable(number1: number3, number2: number4)}');
  print('A soma de ($number3 + $number4) é: ${someDoubleRequired(number1: number3, number2: number4)}');
  print('A soma é: ${someDoubleDefault(number1: number3)}');
  print('A soma é: ${someIntegerOptional(number1)}');
  parametersNormalWithNominees(06, name: 'Adriano', age: 27);
  parametersNormalWithOptional(19, null, 24);
}

// Parâmetros posicionais
int someInteger(int number1, int number2) {
  return number1 + number2;
}

// Parâmetros nomeados nullable
double someDoubleNullable({double? number1, double? number2}) {
  if (number1 != null && number2 != null) {
    return number1 + number2;
  }
  return 0.0;
}

// Parâmetros nomeados requeridos
double someDoubleRequired({required double number1, required double number2}) {
  return number1 + number2;
}

// Parâmetros nomeados com valor default
double someDoubleDefault({double number1 = 0, double number2 = 0}) {
  return number1 + number2;
}

// Parâmetros opcional
int someIntegerOptional([int number1 = 0, int numero2 = 0]) {
  return number1 + numero2;
}

// Mistura parâmetros nomeados e posicionais
void parametersNormalWithNominees(int birthDay, {required String name, required int age}) {
  print('Aniversário $birthDay  | Nome: $name | idade: $age');
}

// Mistura parâmetros nomeados e opcionais
void parametersNormalWithOptional(int birthDay, [String? name, int? age]) {
  print('Aniversário $birthDay  | Nome: ${name ?? 'Anônimo'} | idade: ${age ?? 'Não informado'}');
}
