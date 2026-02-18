void main() {
  //! Detalhe sobre a String
  //! A String é composta por 4 campos (Nome|Idade|Profissão|Estado onde mora)
  final patients = [
    'Rodrigo Rahman|35|desenvolvedor|SP',
    'Manoel Silva|12|estudante|MG',
    'Joaquim Rahman|18|estudante|SP',
    'Fernando Verne|35|estudante|MG',
    'Gustavo Silva|40|desenvolvedor|MG',
    'Sandra Silva|40|Desenvolvedor|MG',
    'Regina Verne|35|dentista|MG',
    'João Rahman|55|jornalista|SP',
    'Adriano Reis|27|desenvolvedor|PR',
  ];

  //! Baseado no array acima monte um relatório onde:
  //! 1 - Apresente os pacientes com mais de 20 anos e print o nome deles
  print('Resolução 1 \n');
  for (var patient in patients) {
    final patientData = patient.split('|');
    final patientAge = patientData[1];
    final ageConverter = int.tryParse(patientAge);
    if (ageConverter != null && ageConverter >= 20) {
      print('Paciente: ${patientData[0]} - Idade: $patientAge');
    }
  }

  //! 2 - Apresente quantos pacientes existem para cada profissão (desenvolvedor, estudante, dentista, jornalista)
  print('\nResolução 2\n');
  int amountDeveloper = 0;
  int amountStudent = 0;
  int amountDentist = 0;
  int amountJornalist = 0;
  int amountMason = 0;

  for (var patient in patients) {
    final patientData = patient.split('|');
    final patientProfession = patientData[2].toLowerCase();
    if (patientProfession.contains('desenvolvedor')) amountDeveloper++;

    if (patientProfession.contains('estudante')) amountStudent++;

    if (patientProfession.contains('dentista')) amountDentist++;

    if (patientProfession.contains('jornalista')) amountJornalist++;

    if (patientProfession.contains('mason')) amountMason++;
  }

  print('''Quantidade de pacientes para:
    Desenvolvedor: $amountDeveloper
    Estudante: $amountStudent
    Dentista: $amountDentist
    Jornalista: $amountJornalist
    Pedreiro: $amountMason''');

  //! 3 - Apresente a quantidade de pacientes que moram em SP
  print('\nResolução 3\n');
  int amountPatientLivingSp = 0;
  for (var patient in patients) {
    final patientData = patient.split('|');
    final state = patientData.last;
    if (state.toLowerCase() == 'sp') {
      amountPatientLivingSp++;
    }
  }

  print('A quantidade de pacientes morando em são paulo é: $amountPatientLivingSp');

  //! RESOLUÇÃO
  //! 1 - Apresente os pacientes com mais de 20 anos e print o nome deles
  print('\nResolução 1 feita pelo professor \n');
  for (final patient in patients) {
    final patientData = patient.split('|');
    final age = int.tryParse(patientData[1]) ?? 0;
    if (age >= 20) {
      print(patientData[0]);
    }
  }

  //! 2 - Apresente quantos pacientes existem para cada profissão (desenvolvedor, estudante, dentista, jornalista) e exiba os nomes
  print('\nResolução 2 feita pelo professor');
  final developers = [];
  final students = [];
  final dentists = [];
  final jornalists = [];

  for (final patient in patients) {
    final patientData = patient.split('|');
    final profession = patientData[2].toLowerCase();
    final name = patientData[0];

    if (profession == 'desenvolvedor') developers.add(name);
    if (profession == 'estudante') students.add(name);
    if (profession == 'dentista') dentists.add(name);
    if (profession == 'jornalista') jornalists.add(name);
  }

  print('\nDesenvolvedores:');
  developers.forEach(print);
  print('\nEstudades:');
  students.forEach(print);
  print('\nDentistas:');
  dentists.forEach(print);
  print('\nJornalistas:');
  jornalists.forEach(print);

  //! 3 - Apresente a quantidade de pacientes que moram em SP
  print('\nResolução 3 feita pelo professor');

  for (var patient in patients) {
    final patientData = patient.split('|');
    final state = patientData.last.toLowerCase();
    if (state == 'sp') {
      print(patientData[0]);
    }
  }
}
