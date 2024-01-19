// Variaveis de nivel superior (null) não podem ser inicialidas depois;
String fullNameSuperior = 'Adriano Gubert';
String? fullNameSuperiorOpc;

void main() {
  // Variaveis locais não precisam ser inicializadas de início;
  String fullName;
  String? fullNameOpc;

  fullName = 'Adriano Reis';
  fullNameOpc = 'Adriano';
  fullNameSuperiorOpc = 'Adriano RG';

  print(fullName.length);
  print(fullNameOpc.length);
  // print(fullNameSuperiorOpc.length); Dart não deixa usar variavel nivel superior que é nulo, mesmo atribuindo qualquer valor;
}
