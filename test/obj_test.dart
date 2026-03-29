import 'package:flutter_test/flutter_test.dart';

abstract class Pessoa {
  late int _id;
  String nome;

  Pessoa(this.nome);

  int get id => _id;

  set id(int id) {
    if (id > 0) {
      _id = id;
    } else {
      throw ArgumentError('Identificador deve ser não negativo.');
    }
  }
}

mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int ano) {
    if (ano > 0) {
      _ano = _ano = ano;
    } else {
      throw ArgumentError('Ano deve ser não negativo.');
    }
  }
}

class Aluno extends Pessoa with Ano {
  Aluno(super.nome, int ano) {
    this.ano = ano;
  }
}

// 5 - Classe Professor criada
class Professor extends Pessoa {
  Professor(super.nome);
}

class Disciplina {
  String nome;
  Disciplina(this.nome);
}

class Turma with Ano {
  Disciplina disciplina;
  // 5 - Atributo Professor adicionado
  Professor professor; 
  final List<Aluno> _alunos = [];

  // 5 - Construtor atualizado
  Turma(this.disciplina, this.professor, int ano) {
    this.ano = ano;
  }

  void matricular(Aluno aluno) {
    if (aluno.ano == ano) {
      _alunos.add(aluno);
    } else {
      throw ArgumentError('Ano deve ser mesmo.');
    }
  }
}

class Historico extends Turma {
  Map<Aluno, List<double>> notas = {};

  // 6 - Correção do construtor: passando os parâmetros corretamente para o super
  Historico(Disciplina disciplina, Professor professor, int ano) 
      : super(disciplina, professor, ano);

  @override
  void matricular(Aluno aluno) {
    super.matricular(aluno);
    notas[aluno] = [];
  }

  double media(Aluno aluno) {
    if (!notas.containsKey(aluno) || notas[aluno]!.isEmpty) return 0.0;
    
    double soma = 0;
    for (double nota in notas[aluno]!) {
      soma += nota;
    }
    // Divisão pela quantidade de notas do aluno
    return soma / notas[aluno]!.length;
  }

  // 6 - Método de verificação de aprovação
  bool isAprovado(Aluno aluno) {
    return media(aluno) > 6.0;
  }
}

void main() {
  // 7 - Testes atualizados
  test('Testar matrícula e aprovação', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor prof = Professor('João');
    
    // Agora o Histórico recebe o Professor corretamente
    Historico historico1 = Historico(disciplina1, prof, 2023);

    Aluno aluno1 = Aluno('Maria', 2023);
    aluno1.id = 1;
    historico1.matricular(aluno1);

    // Adicionando notas para teste
    historico1.notas[aluno1] = [8.0, 5.0]; // Média 6.5
    
    expect(historico1.media(aluno1), 6.5);
    expect(historico1.isAprovado(aluno1), isTrue);

    // Teste de erro de ID (conforme o código original)
    try {
      aluno1.id = 0;
    } catch (e) {
      expect(e, isA<ArgumentError>());
    }
  });
}