//? Manipulando String
void main() {
  final name = 'Adriano Reis';

  final subStringName = name.substring(7); // Corta as primeiras 7 letras
  print(subStringName);

  final subStringName2 = name.substring(0, 7); // Corta o início até o final digitado
  print(subStringName2);
  // Onder usar ?
  final sex = 'Masculino';
  final sexAcrony = sex.substring(0, 1);
  print(sexAcrony);
  if (sexAcrony == 'M') {
    print('Masculino');
  }
  // Mas tem um jeito mais inteligente de comparar os primeiros caracteres
  if (sex.startsWith('M')) {
    print('Masculino com startWish');
  }

  if (name.contains('Reis')) {
    print('Familia Reis');
  }

  //? split
  // Pegar algum valor separado da string
  final patient = 'Adriano Reis|27|Desenvolvedor Mobile|PR';
  final patientData = patient.split('|');
  // printar nome e estado o paciente
  print('Nome: ${patientData[0]} - Estado: ${patientData[3]}');

  final patients = [
    'Adriano Reis|27|Desenvolvedor mobile|PR',
    'Katrine Eduarda|24|Financeiro|PR',
    'Juarez Gonzaga|63|Aposentando|SC',
  ];
  int quantityPatientsFor = 0;
  int quantityPatientsForEach = 0;

  // usando for para printar nome, idade e profissão de todos os pacientes
  for (var patient in patients) {
    final patientsData = patient.split('|');
    ++quantityPatientsFor;
    print(
      '(for) Paciente: $quantityPatientsFor - Nome: ${patientsData[0]} Idade: ${patientsData[1]} Profissão: ${patientsData[2]}',
    );
  }

  // usando forEach
  patients.forEach((patient) {
    final patientsData = patient.split('|');
    ++quantityPatientsForEach;
    print(
      '(forEach) Paciente: $quantityPatientsForEach - Nome: ${patientsData[0]} Idade: ${patientsData[1]} Profissão: ${patientsData[2]}',
    );
  });
}
