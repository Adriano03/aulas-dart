void main() {
  //? Operadores relacionais, tem 6 tipos...
  /* 
    == (Igualdade), != (diferença)
    > (Maior que), < (Menor que)
    >= (Maior igual que), <= (Menor igual que) 
  */

  final age = 18;
  final typePet = 'Gato';

  if (age == 18) {
    print('Pode fazer a habilitação');
  }

  if (age > 17) {
    print('Não pode fazer a habilitação');
  }

  if (age >= 18) {
    print('Pode fazer a habilitação');
  }

  if (typePet != 'Cachorro') {
    print('Desculpe mas não temos nada para seu pet');
  }
}
