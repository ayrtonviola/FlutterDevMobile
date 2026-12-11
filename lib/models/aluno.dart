// 1. Classe abstrata Pessoa
abstract class Pessoa {
  String _nome;

  Pessoa(String nome) : _nome = _validarNome(nome);

  String get nome => _nome;

  set nome(String valor) {
    _nome = _validarNome(valor);
  }

  static String _validarNome(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('O nome não pode ser vazio.');
    }
    return valor.trim();
  }
}

// 2. Mixin Ano
mixin Ano {
  int _anoLetivo = DateTime.now().year;

  int get anoLetivo => _anoLetivo;

  set anoLetivo(int valor) {
    _anoLetivo = validarAnoLetivo(valor);
  }

  int validarAnoLetivo(int valor) {
    final anoAtual = DateTime.now().year;
    if (valor < 2000 || valor > anoAtual + 1) {
      throw ArgumentError('Ano letivo inválido: $valor');
    }
    return valor;
  }
}

// 3. Classe Aluno herdando de Pessoa e usando o Mixin Ano
class Aluno extends Pessoa with Ano {
  String _matricula;
  double _nota1;
  double _nota2;

  Aluno({
    required String nome,
    required String matricula,
    required int anoLetivo,
    required double nota1,
    required double nota2,
  })  : _matricula = _validarMatricula(matricula),
        _nota1 = _validarNota(nota1, 'Nota 1'),
        _nota2 = _validarNota(nota2, 'Nota 2'),
        super(nome) {
    this.anoLetivo = anoLetivo;
  }

  // Getters e Setters com validações
  String get matricula => _matricula;
  set matricula(String valor) => _matricula = _validarMatricula(valor);

  double get nota1 => _nota1;
  set nota1(double valor) => _nota1 = _validarNota(valor, 'Nota 1');

  double get nota2 => _nota2;
  set nota2(double valor) => _nota2 = _validarNota(valor, 'Nota 2');

  // Cálculo da média
  double get media => (_nota1 + _nota2) / 2;

  static String _validarMatricula(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('A matrícula não pode ser vazia.');
    }
    return valor.trim();
  }

  static double _validarNota(double valor, String campo) {
    if (valor.isNaN || valor < 0 || valor > 10) {
      throw ArgumentError('$campo deve estar entre 0 e 10.');
    }
    return valor;
  }

  // Conversão para Map (para enviar ao Firebase depois)
  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'matricula': matricula,
      'anoLetivo': anoLetivo,
      'nota1': nota1,
      'nota2': nota2,
      'media': media,
    };
  }

  // Reconstrução a partir de um Map
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String,
      matricula: map['matricula'] as String,
      anoLetivo: (map['anoLetivo'] as num).toInt(),
      nota1: (map['nota1'] as num).toDouble(),
      nota2: (map['nota2'] as num).toDouble(),
    );
  }
}