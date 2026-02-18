//? Funções

void main() {
  final calculatedValue = someInteger(10, 15);
  print('A soma de dois inteiros é $calculatedValue');
}

int someInteger(int number1, int number2) {
  print('Executando a soma de inteiros($number1, $number2)');
  return number1 + number2;
}

//? As funções é divido em três partes são elas:
//? 1- tipo retorno
//? 2- nome
//? 3- parâmetros (normais, nomeados e opcionais)