class Professional {
  final String nome;
  final String coren;
  final String telefone;
  final String cargo;

  Professional({
    required this.nome,
    required this.coren,
    required this.telefone,
    required this.cargo,
  });
}

final List<Professional> professionals = [
  Professional(
    nome: 'Maria Silva',
    coren: '12345',
    telefone: '(61) 99999-9999',
    cargo: 'Enfermeiro',
  ),
];