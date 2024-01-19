//? While e Do While

void main() {
  // Diferente do for que contém início; condição; incremento; o while tem apenas a condição
  var number = 0;
  print('while convecional');
  while (number < 10) {
    print(number);
    number++;
  }

  print('do while'); // Entra no do pelo menos uma vez mesmo que a condição seja falso
  var index = 0;
  do {
    print(index);
  } while (index > 0);
}
