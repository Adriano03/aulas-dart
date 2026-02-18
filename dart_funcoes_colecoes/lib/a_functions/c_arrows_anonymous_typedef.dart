//? Funções arrows ( ()=> ) , anônimas e typedef

// ignore_for_file: prefer_function_declarations_over_variables

void main() {
  final int number1 = 12;
  final int number2 = 15;

  print('Soma arrow de ($number1 + $number2) é: ${someInteger(number1, number2)}');
  someIntegerWithVoid(number1, number2);

  // anônimos
  () {
    print('Função anônima');
  }();

  () {
    print('Função anônima sem o (), desse modo não é chamado');
  };

  final anyFunction = () {
    print('Chamou a função da variável');
    return 'Qualquer coisa';
  };

  print(anyFunction());

  someIntegerWithVoid; // Desse modo não chama a função

  print('\nIniciando callFunctionFromParameter');
  callFunctionFromParameter(
    (name) {
      print('Dentro callFunctionFromParameter');
      print(name);
    },
  );
  print('Finalizando callFunctionFromParameter');
  print('\n Chamada função com typedef');
  funWithouTypedef((name, {qq, x, x1}) => 'null');
  funWithTypedef((name, {qq, x, x1}) => 'null');
}

// arrows
int someInteger(int number1, int number2) => number1 + number2;
void someIntegerWithVoid(int number1, int number2) => print('Soma arrow com void: ${number1 + number2}');

// Função que recebe outra função como parâmetro
void callFunctionFromParameter(void Function(String name) functionReceiveName) {
  final String fullName = 'Adriano Reis';
  print('Finalizando a função callFunctionFromParameter');
  print('Chamando a função functionReceiveName');
  functionReceiveName(fullName);
}

void callFunctionWithTypedef(FunctionReceiveName functionReceiveName) {
  final String fullName = 'Adriano Reis';
  print('Chamando a função functionReceiveName');
  functionReceiveName(fullName);
}

// typedef
// É util quando tem uma função complexa e precisa ser chamada em vários lugares,
// em vez de fazer a função direto no parâmetro, cria uma typedef e reutiliza
typedef FunctionReceiveName = void Function(String name);
// Exemplo de função complexa que seria bom reutilizar
typedef FunctionComplex = String Function(String name, {required String? x, required String? x1, int? qq});

// Sem o typedef a função ficaria assim:
void funWithouTypedef(String Function(String name, {required String? x, required String? x1, int? qq})) {}
// a mesma função com o typedef fica assim
void funWithTypedef(FunctionComplex functionComplex) {}
