// ignore_for_file: unused_local_variable

void main() {
  // final - Após ser criada é impossível ser alterada (Imutáveis). 
  // Definida em tempo de execução (Runtime)
  final String nameFinal = 'Adriano Reis Gubert';
  // name = 'Novo nome'; Erro: The final variable 'name' can only be set once

  // const - Semelhante ao final, porém precisa está com o dado inicializado em momento de compilação
  // Definida em tempo de compilação
  const String nameConst = 'Adriano Reis';
  // const nameConst2 = nameFinal;  Não pode ser atribuido com variáveis que não sejam const
}
