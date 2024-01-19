//? Operador Switch
void main() {
  final dayOfWeek = 2;

  String dayOfWeekStr = '';

  switch (dayOfWeek) {
    case 0:
      dayOfWeekStr = 'Domingo';
      // Dentro do case posso fazer qualquer lógica;
      break;
    case 1:
      dayOfWeekStr = 'Segunda-Feira';
      break;
    case 2:
      dayOfWeekStr = 'Terça-feira';
      break;
    case 3:
      dayOfWeekStr = 'Quarta-feira';
      break;
    default:
      dayOfWeekStr = 'Não encontrado';
      break;
  }

  print(dayOfWeekStr);

  final age = 19;

  switch (age) {
    case 18: // Se a resposta for a mesma, pode unir os cases
    case 19:
      print('Maior de idade');
      break;
    default:
      print('Maior de idade');
      break;
  }
}
