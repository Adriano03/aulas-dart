//? Acesso condicional à propriedade

String? fullName;

void main() {
  final fullNameLocal = fullName;
  if (fullNameLocal != null) {
    print(fullNameLocal.toUpperCase());
  } else {
    print('Nome não preenchido');
  }
  // Ouu dessa forma:
  final fullNameLocal2 = fullName ?? 'Nome2 não preenchido';
  print(fullNameLocal2.toUpperCase());

  // Com o acesso condicional a propridade basta fazer isso:
  print(fullName?.toUpperCase() ?? 'Nome não preenchido com conditional property'); // Se for nulo não faz nada, se não for faz a condição
}
