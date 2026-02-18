void main() {
  List<int> numbers = List.generate(10, (index) => index);
  numbers.forEach(print);

  //* Expand
  var list = [
    [1, 2, 3],
    [4, 5, 6],
  ];
  print(list[1][2]);

  //? Como unir essas duas listas?
  // 1° forma
  var newList = [...list[0], ...list[1]];
  print(newList);

  // 2° forma (MELHOR)
  var newList3 = list.expand((element) => element).toList();
  print(newList3);

  print('------------------ ANY ------------------');
  //* any
  final searchName = ['Adriano', 'José', 'Malvio'];
  if (searchName.any((name) => name == 'Malvio')) {
    print('Achou');
  } else {
    print('Não achou');
  }

  print('------------------ EVERY ------------------');
  //* every

  //? Verifica se todos os elementos na lista atendem a uma determinada condição
  if (searchName.every((name) => name.contains('a'))) {
    print('Todos os nomes contém a letra A');
  } else {
    print('Algum dos nomes não contém a letra A');
  }

  print('------------------ SORT ------------------');
  //* sort e compateTo

  var sortingNumber = [3, 2, 6, 8, 12, 64, 123, 7, 19, 1, 5];
  sortingNumber.sort();
  print(sortingNumber);

  var sortingNames = ['Katy', 'Adri', 'Jonas', 'Rafa', 'Zenom', 'Barba'];
  sortingNames.sort();
  print(sortingNames);

  var sortingAgePatient = [
    'Leandro|35',
    'Adriano|27',
    'Manchinha|5',
    'Malvio|19',
    'José|18',
    'Katrine|24',
  ];
  //? Ordenar pacientes por idade
  sortingAgePatient.sort(
    (patientA, patinetB) {
      final aAge = int.parse(patientA.split('|')[1]);
      final bAge = int.parse(patinetB.split('|')[1]);
      return aAge.compareTo(bAge);
    },
  );
  print(sortingAgePatient);
}
