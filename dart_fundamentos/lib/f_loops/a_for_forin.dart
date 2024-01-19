//? For e ForIn
void main() {
  final numbers = List.generate(5, (index) => index);
  final names = ['Katrine', 'Adriano', 'José', 'Renilson', 'Jonas'];

  // for convencional
  for (var i = 0; i < numbers.length; i++) {
    print(numbers[i]);
  }

  // for in
  for (var name in names) {
    print(name);
  }
  print('');
  // for convencional com break
  for (var i = 0; i < names.length; i++) {
    print(names[i]);
    if (names[i] == 'José') break;
  }

  // for in com break
  for (var number in numbers) {
    print(number);
    if (number == 2) break;
  }

  // Porque usar for convencional ?
  for (var i = 0; i < names.length; i++) {
    print('Para quando índice for 1 ${names[i]}');
    if (i == 1) break;
  }
}
