//? Tratamento de nulo, operador com reconhecimento nulo
String? name;
void main() {
  // Modo mais trabalhoso
  final fullName = name != null ? '$name Reis' : 'Adriano Reis';
  print('Modo trabalhoso $fullName');

  final surname = 'Reis';
  final fullNameBest = '${name ?? 'Adriano'} $surname';

  print(fullNameBest);
}
