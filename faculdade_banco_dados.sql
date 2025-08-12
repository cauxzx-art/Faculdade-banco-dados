-- Criando tabela de Alunos
CREATE TABLE aluno (
  id_aluno INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  cpf VARCHAR(11),
  data_nascimento DATE
);

-- Criando tabela de Professores
CREATE TABLE professor (
  id_professor INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  cpf VARCHAR(11),
  especialidade VARCHAR(100)
);

-- Criando tabela de Cursos
CREATE TABLE curso (
  id_curso INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  carga_horaria INT
);

-- Criando tabela de Disciplinas
CREATE TABLE disciplina (
  id_disciplina INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  id_curso INT,
  id_professor INT,
  FOREIGN KEY (id_curso) REFERENCES curso(id_curso),
  FOREIGN KEY (id_professor) REFERENCES professor(id_professor)
);

-- Criando tabela de Turmas
CREATE TABLE turma (
  id_turma INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100),
  semestre VARCHAR(10),
  id_curso INT,
  FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

-- Criando tabela de Notas
CREATE TABLE nota (
  id_nota INT PRIMARY KEY AUTO_INCREMENT,
  id_aluno INT,
  id_disciplina INT,
  nota DECIMAL(4,2),
  FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
  FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina)
);
