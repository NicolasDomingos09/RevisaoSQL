CREATE DATABASE faculdade;
USE faculdade;

CREATE TABLE alunos
(
    ra    INT                   NOT NULL,
    nome  VARCHAR(100)          NOT NULL,
    idade INT CHECK (idade > 0) NOT NULL
        PRIMARY KEY (ra)
);

CREATE TABLE disciplina
(
    codigo        INT                             NOT NULL IDENTITY (1,1),
    nome          VARCHAR(100)                    NOT NULL,
    carga_horaria INT CHECK (carga_horaria >= 32) NOT NULL
        PRIMARY KEY (codigo)
);

CREATE TABLE titulacao
(
    codigo INT IDENTITY (1,1) NOT NULL,
    titulo VARCHAR(100)       NOT NULL
        PRIMARY KEY (codigo)
);

CREATE TABLE professor
(
    registro  INT          NOT NULL IDENTITY (1111,1),
    nome      VARCHAR(100) NOT NULL,
    titulacao INT          NOT NULL
        PRIMARY KEY (registro)
        FOREIGN KEY (titulacao) REFERENCES titulacao (codigo)
);

CREATE TABLE curso
(
    codigo INT          NOT NULL IDENTITY (1,1),
    nome   VARCHAR(100) NOT NULL,
    area   VARCHAR(100) NOT NULL
        PRIMARY KEY (codigo)
);

CREATE TABLE aluno_disciplina
(
    codigo_disciplina INT NOT NULL,
    RA_aluno          INT NOT NULL
        PRIMARY KEY (codigo_disciplina, RA_aluno)
        FOREIGN KEY (codigo_disciplina) REFERENCES disciplina (codigo),
    FOREIGN KEY (RA_aluno) REFERENCES alunos (ra),
);

CREATE TABLE professor_disciplina
(
    codigo_disciplina  INT NOT NULL,
    registro_professor INT NOT NULL
        PRIMARY KEY (codigo_disciplina, registro_professor)
        FOREIGN KEY (codigo_disciplina) REFERENCES disciplina (codigo),
    FOREIGN KEY (registro_professor) REFERENCES professor (registro)
);

CREATE TABLE disciplina_curso
(
    codigo_disciplina INT NOT NULL,
    codigo_curso      INT NOT NULL
        PRIMARY KEY (codigo_disciplina, codigo_curso)
        FOREIGN KEY (codigo_disciplina) REFERENCES disciplina (codigo),
    FOREIGN KEY (codigo_curso) REFERENCES curso (codigo)
);

INSERT INTO alunos (RA, Nome, Idade)
VALUES (3416, 'DIEGO PIOVESAN DE RAMOS', 18),
       (3423, 'LEONARDO MAGALHÃES DA ROSA', 17),
       (3434, 'LUIZA CRISTINA DE LIMA MARTINELI', 20),
       (3440, 'IVO ANDRÉ FIGUEIRA DA SILVA', 25),
       (3443, 'BRUNA LUISA SIMIONI', 37),
       (3448, 'THAÍS NICOLINI DE MELLO', 17),
       (3457, 'LÚCIO DANIEL TÂMARA ALVES', 29),
       (3459, 'LEONARDO RODRIGUES', 25),
       (3465, 'ÉDERSON RAFAEL VIEIRA', 19),
       (3466, 'DAIANA ZANROSSO DE OLIVEIRA', 21),
       (3467, 'DANIELA MAURER', 23),
       (3470, 'ALEX SALVADORI PALUDO', 42),
       (3471, 'VINÍCIUS SCHVARTZ', 19),
       (3472, 'MARIANA CHIES ZAMPIERI', 18),
       (3482, 'EDUARDO CAINAN GAVSKI', 19),
       (3483, 'REDNALDO ORTIZ DONEDA', 20),
       (3499, 'MAYELEN ZAMPIERON', 22);

INSERT INTO Disciplina (nome, carga_horaria)
VALUES ('Laboratório de Banco de Dados', 80),
       ('Laboratório de Engenharia de Software', 80),
       ('Programação Linear e Aplicações', 80),
       ('Redes de Computadores', 80),
       ('Segurança da informação', 40),
       ('Teste de Software', 80),
       ('Custos e Tarifas Logísticas', 80),
       ('Gestão de Estoques', 40),
       ('Fundamentos de Marketing', 40),
       ('Métodos Quantitativos de Gestão', 80),
       ('Gestão do Tráfego Urbano', 80),
       ('Sistemas de Movimentação e Transporte', 40);

INSERT INTO Titulacao (Titulo)
VALUES ('Especialista'),
       ('Mestre'),
       ('Doutor');

INSERT INTO Professor (Nome, Titulacao)
VALUES ('Leandro', 2),
       ('Antonio', 2),
       ('Alexandre', 3),
       ('Wellington', 2),
       ('Luciano', 1),
       ('Edson', 2),
       ('Ana', 2),
       ('Alfredo', 1),
       ('Celio', 2),
       ('Dewar', 3),
       ('Julio', 1);

INSERT INTO Curso (Nome, Area)
VALUES ('ADS', 'Ciências da Computação'),
       ('Logística', 'Engenharia Civil');

INSERT INTO Aluno_Disciplina (Codigo_Disciplina, RA_Aluno)
VALUES (1, 3416),
       (4, 3416),
       (1, 3423),
       (2, 3423),
       (5, 3423),
       (6, 3423),
       (2, 3434),
       (5, 3434),
       (6, 3434),
       (1, 3440),
       (5, 3443),
       (6, 3443),
       (4, 3448),
       (5, 3448),
       (6, 3448),
       (2, 3457),
       (4, 3457),
       (5, 3457),
       (6, 3457),
       (1, 3459),
       (6, 3459),
       (7, 3465),
       (11, 3465),
       (8, 3466),
       (11, 3466),
       (8, 3467),
       (12, 3467),
       (8, 3470),
       (9, 3470),
       (11, 3470),
       (12, 3470),
       (7, 3471),
       (7, 3472),
       (12, 3472),
       (9, 3482),
       (11, 3482),
       (8, 3483),
       (11, 3483),
       (12, 3483),
       (8, 3499);

INSERT INTO Professor_Disciplina (Codigo_Disciplina, Registro_Professor)
VALUES (1, 1111),
       (2, 1112),
       (3, 1113),
       (4, 1114),
       (5, 1115),
       (6, 1116),
       (7, 1117),
       (8, 1118),
       (9, 1117),
       (10, 1119),
       (11, 1120),
       (12, 1121);

INSERT INTO Disciplina_Curso (Codigo_Disciplina, Codigo_Curso)
VALUES (1, 1),
       (2, 1),
       (3, 1),
       (4, 1),
       (5, 1),
       (6, 1),
       (7, 2),
       (8, 2),
       (9, 2),
       (10, 2),
       (11, 2),
       (12, 2);

SELECT *
FROM alunos;
SELECT *
FROM disciplina;
SELECT *
FROM professor;
SELECT *
FROM aluno_disciplina;
SELECT *
FROM curso;
SELECT *
FROM titulacao;


-- Fazer uma pesquisa que permita gerar as listas de chamadas, com RA e nome por disciplina
SELECT a.RA,
       a.nome,
       d.nome
FROM alunos a
         INNER JOIN aluno_disciplina ad ON a.ra = ad.RA_aluno
         INNER JOIN disciplina d ON ad.codigo_disciplina = d.codigo;

-- Fazer uma pesquisa que liste o nome das disciplinas e o nome dos professores que as ministram
SELECT d.nome AS Disciplina,
       p.nome AS Professor
FROM disciplina d
         INNER JOIN professor_disciplina pd ON d.codigo = pd.codigo_disciplina
         INNER JOIN professor p ON p.registro = pd.registro_professor;

-- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o nome do curso
SELECT c.nome,
       d.nome
FROM curso c
         INNER JOIN disciplina_curso dc on c.codigo = dc.codigo_curso
         INNER JOIN disciplina d ON d.codigo = dc.codigo_disciplina
WHERE d.nome LIKE 'Laboratório de Banco de Dados';

-- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne sua área
SELECT c.area AS Area,
       d.nome AS Disciplina
FROM curso c
         INNER JOIN disciplina_curso dc on c.codigo = dc.codigo_curso
         INNER JOIN disciplina d ON d.codigo = dc.codigo_disciplina
WHERE d.nome LIKE 'Laboratório de %';

-- Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o título do professor que a ministra
SELECT p.nome AS Professor,
       d.nome AS Disciplina
FROM professor p
         INNER JOIN professor_disciplina pd ON p.registro = pd.registro_professor
         INNER JOIN disciplina d ON d.codigo = pd.codigo_disciplina
WHERE d.nome LIKE 'Laboratório de Banco de Dados';

-- Fazer uma pesquisa que retorne o nome da disciplina e quantos alunos estão matriculados em cada uma delas
SELECT d.nome      AS Disciplina,
       COUNT(a.RA) AS Alunos_Matriculados
FROM disciplina d
         INNER JOIN aluno_disciplina ad ON d.codigo = ad.codigo_disciplina
         INNER JOIN alunos a ON ad.RA_aluno = a.ra
GROUP BY d.nome;

-- Fazer uma pesquisa que, dado o nome de uma disciplina, retorne o nome do professor.
-- Só deve retornar de disciplinas que tenham, no mínimo, 5 alunos matriculados
SELECT
    p.nome AS Professor,
    d.nome AS Disciplina
FROM
    professor p
        INNER JOIN professor_disciplina pd ON p.registro = pd.registro_professor
        INNER JOIN disciplina d ON pd.codigo_disciplina = d.codigo
        INNER JOIN aluno_disciplina ad ON d.codigo = ad.codigo_disciplina
WHERE d.nome LIKE 'Gestão %'
GROUP BY p.nome, d.nome
HAVING COUNT(ad.RA_aluno) >= 5;

--Fazer uma pesquisa que retorne o nome do curso e a quatidade de professores cadastrados que ministram aula nele.
-- A coluna de ve se chamar quantidade
SELECT  c.nome AS Curso,
        COUNT(pd.registro_professor) AS Quantidade
FROM curso c
INNER JOIN disciplina_curso dc ON c.codigo = dc.codigo_curso
INNER JOIN professor_disciplina pd ON pd.codigo_disciplina = dc.codigo_disciplina
GROUP BY c.nome;
