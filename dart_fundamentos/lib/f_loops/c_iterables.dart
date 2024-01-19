//? Iterables

void main() {
  final numbers = List.generate(10, (index) => index);
  print('for');
  for (var i = 0; i < numbers.length; i++) {
    if (i == 5) continue;
    print(numbers[i]);
  }

  print('where');
  numbers.where((number) => number != 5).forEach((number) => print(number));

  print('takeWhile'); // Gere a lista até 6, remova o 5 e tranforme em lista
  final numberAt6 = numbers.takeWhile((number) => number < 7).where((number) => number != 5).toList();
  print(numberAt6);

  print('skipWhile'); // Remova até 6
  final removeAt5 = numbers.skipWhile((number) => number < 6).toList();
  print(removeAt5);

  print('skipWhile com String');
  final alphabet = ['a', 'b', 'c', 'd', 'e', 'f', 'g'];
  final letterSkip = alphabet.skipWhile((letter) => letter != 'c');
  print(letterSkip);

  print('map');
  // Transformar lista de int em String
  final numberStringList = numbers.map((number) => 'Número é $number').toList();
  print(numberStringList);

  print('reversed');
  final revertNumbers = numbers.reversed.toList();
  print(revertNumbers);
}
