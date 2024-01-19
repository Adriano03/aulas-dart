void main() {
  //? Operadores lógicos
  /* 
  && (E) Todas as condições precisam ser verdadeiro
  || (OU) Pelo menos uma das condições precisam ser verdadeiras
- ! (Não) Nega a verificação, se for true vira false e vice versa
  */

  final genre = 'M';
  final age = 18;

  //? Regra negócio: Precisa ser masculino e maior que 18 para entrar
  if (genre == 'M' && age >= 18) {
    print('Pode entrar (==)');
  } else {
    print('Não pode entrar (==)');
  }

  //? Regra negócio: Precisa ser masculino ou maior que 18 para entrar
  if (genre == 'M' || age >= 18) {
    print('Pode entrar (||)');
  } else {
    print('Não pode entrar (||)');
  }

  //? Regra negócio: Não entra se for masculino ou maior que 18 para 
  if (!(genre == 'M' || age >= 18)) {
    print('Pode entrar (!)');
  } else {
    print('Não pode entrar (!)');
  }


}
