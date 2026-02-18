//? Toda lista quando passado por parâmtro não é criado uma nova referência, e sim utilizada a mesma
//? Ou seja, se eu alterar esse dado dentro de uma função. Toda a sua referência é alterada
void main() {
  List<String> names = ['Adriano'];
  print('hashCodeNames: ${names.hashCode}'); //! Mesma referência na memória

  print(names);
  addNames(names);
  print(names);

  String name = 'Adriano';
  print(name);
  print('hashCode: ${name.hashCode}}');
  changeName(name);
  print('hashCode: ${name.hashCode}}');
  print(name);
}

void addNames(List<String> names) {
  print('hashCodeNames: ${names.hashCode}'); //! Mesma referência na memória

  names.add('Katrine');
}

void changeName(String name) {
  name += ' Reis Gubert';
  print(name);
  print('hashCode: ${name.hashCode}}');
}
