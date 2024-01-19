//? Manipulando listas

void main() {
  final List<int> numbers = [1, 2, 3, 4];
  print(numbers);
  numbers.add(5); // add adicionar ao final da lista
  print(numbers);
  numbers.addAll([6, 7, 8]); // addAll Adiciona a lista inteira e não apenas o elemento da lista
  print(numbers);
  //                0         1         2...
  final names = ['Katrine', 'José', 'Renilson', 'Jonas'];
  print(names);
  names.add('Carlos');
  print(names);

  names.insert(0, 'Adriano'); // insert insere no índice desejado
  print(names);

  names.remove('Carlos'); // Remove. Remover o item da lista, precisa ser exatamente o mesmo nome ou id
  print(names);

  names.removeWhere((name) => name == 'José'); // removeWhere percorre a lista, e remove se condição for verdadeiro
  print(names);

  print(names[0]); // Acesso ao indice da lista ou pegar primeiro (se for primeiro é errado)
  print(names[names.length - 1]); // Pegar último item da lista (modo errado)
  print('Primeiro item ${names.first} Último item ${names.last}');

  final firstName = names.firstWhere((name) => name == 'Renilson'); // Retorna o primeiro se condição for true
  print(firstName);

  final numbersGenerate = List.generate(10, (index) => index);
  print(numbersGenerate); // Gerar lista com base no length

  final repetition = List.filled(10, 'Repetir');
  print(repetition); // Gera lista literalmente com o valor passado

  final numbersGenerateForCalculateWithReduce = List.generate(100, (index) => index + 1);
  final someReduce = numbersGenerateForCalculateWithReduce.reduce((value, number) => value + number);
  print('Soma com reduce $someReduce'); // Reduce não pode ser usado em listas vazias

  final numbersGenerateForCalculateWithFold = List.generate(100, (index) => index + 1);
  final someFold = numbersGenerateForCalculateWithFold.fold(
    0,
    (previousValue, number) => previousValue = previousValue + number,
  );
  print('Soma com fold $someFold'); // Fold pode ser usado em listas vazias e especificar o início

  //? Spread Operator (...)
  final listNumbersSpread = [1, 2, 3];
  final listNumbersSpreadB = [4, 5, 6];

  // Para unir essas duas listas eu posso usar o addAll, irá funcionar
  listNumbersSpread.addAll(listNumbersSpreadB);
  print('Unir lista com addAll $listNumbersSpread');

  final listNumbersSpreadC = [...listNumbersSpread, 7, 8, 9];
  print('Unir lista com spread $listNumbersSpreadC');

  //? collection if
  final isPromotion = true;

  final products = [
    'Laranja',
    'Abacaxi',
    'Pão francês',
    if (isPromotion) 'Pessego enlatado',
  ];

  print('Lista com collection if $products');

  //? collection for
  final listInts = [1, 2, 3];
  final listStrings = [
    '#0',
    for (var i in listInts) '#$i',
  ];
  print('Lista com collection for $listStrings');

  //! Importante: Implementar todas as opções que existem na lista, Ex(listStrings.algumaCoisa)
  final listConverterJoin = listStrings.join(' - ');
  print('Valores separados com Join $listConverterJoin');
}
