-- EXERCICIO 1:

create database dbVeterinaria;
create database dbOficina;
create database dbEscolaIdiomas;
create database dbMaterias;

show databases; 

use dbOficina;  -- deixa selecionado nesse banco de dados

-- EXERCICIO 2:

CREATE DATABASE dbAcademia;
SHOW DATABASES;
USE dbAcademia;

-- EXERCICIO 3:

USE dbOficina;

CREATE TABLE veiculo (
	id_veiculo INT PRIMARY KEY, -- identifica cada registro de forma unica, como id e cpf, NAO PODE SE REPETIRR, e nem pode ser igual
    placa VARCHAR(10) NOT NULL UNIQUE,
    modelo VARCHAR(100) NOT NULL,
    ano YEAR, -- pode usar outro tipo de dado no cas int
    valor_estimado DECIMAL(10, 2),
    ativo BOOLEAN DEFAULT TRUE
);

SHOW TABLES; -- mostra o nome das tabelas, o externo
DESCRIBE veiculo;

-- EXERCICIO 4:

USE dbOficina;
DESCRIBE veiculo; -- mostra o interno, os tipos de dados

-- EXERCICIO 5

USE dbOficina;

ALTER TABLE veiculo
ADD marca VARCHAR(50) NOT NULL;

ALTER TABLE veiculo
ADD cor VARCHAR(30);

ALTER TABLE veiculo 
MODIFY modelo VARCHAR(150) NOT NULL;

ALTER TABLE veiculo 
RENAME COLUMN valor_estimado TO valor_mercado;

DESCRIBE veiculo;

-- EXERCICIO 6

DROP DATABASE IF EXISTS dbVeterinaria;
SHOW DATABASES;

-- EXERCICIO 7

CREATE DATABASE dbOficinaHomologacao;
CREATE DATABASE dbEscolaHomologacao;

SHOW DATABASES;

USE dbOficinaHomologacao;

USE dbEscolaHomologacao;

DROP DATABASE IF EXISTS dbOficinaHomologacao;
DROP DATABASE IF EXISTS dbEscolaHomologacao;

SHOW DATABASES;

-- EXERCICIO 8

SHOW DATABASES;
USE dbOficina;
SHOW TABLES;
DESCRIBE veiculo;
USE dbEscolaIdiomas;
SHOW TABLES;
USE dbOficina;

-- EXERCICO 9

USE dbEscolaIdiomas;

-- pegando as duas tabelas que foram descritas no exercicio, a gnt vai usar
-- na oficina e criar curso e professor, 

CREATE TABLE curso (
    id_curso INT PRIMARY KEY, -- identificador, ou seja, cada aluno tem um id diferente, ele nao se repete, e é o que determina para que cada aluno seja diferente, unico 
    nome VARCHAR(100) NOT NULL UNIQUE, -- ate 100 caractere, obrigatório e único
    carga_horaria INT NOT NULL, -- numero inteiro e obrigatorio
    valor DECIMAL(10,2) NOT NULL CHECK (valor >= 0), -- valor em real com duas casas decimais, ele checa, nao pdoe ser negativo 
    ativo BOOLEAN DEFAULT TRUE -- inicialmente ativo 
);

CREATE TABLE professor (
    id_professor INT PRIMARY KEY, -- identificadpr 
    nome VARCHAR(120) NOT NULL, -- ate 100, obrigatorio 
    email VARCHAR(150) NOT NULL UNIQUE, -- ate 150, obrigatorio e unico
    data_admissao DATE NOT NULL, -- data obrigatoria 
    ativo BOOLEAN DEFAULT TRUE -- inicialmente ativo 
);

SHOW TABLES; -- conferindo se as tables existens 

DESCRIBE curso; -- conferindo estrutura

DESCRIBE professor; -- conferindo estrutura dessa tabela

-- EXERCICIO 10

CREATE TABLE turma (
    id_turma INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    data_inicio DATE NOT NULL,
    horario TIME NOT NULL,
    id_curso INT NOT NULL,

    CONSTRAINT fk_turma_curso -- esta criando uma regra qaue esta ligando s TABELA TURMA com CURSO 
    -- SE EU TIRAR, continua funcionando, mas nao dei  um nome especifico para essa tabela 
        FOREIGN KEY (id_curso) -- essa coluna da tabela TURMA faz a ligação a tabela CURSSO
        REFERENCES curso(id_curso) -- o id_curso da TURMA fazreferencia ao curso id_curso da tabela curso, ou seja isso cria a ligação 
);

DESCRIBE turma;

-- EXERCICIO 11

ALTER TABLE turma -- alterar uma tabela que ja existe 
ADD COLUMN id_professor INT NOT NULL; -- adicionar uma nova coluna, e ela será do tipo inteiro
-- toda turma deverá ter um professor responsável pq nao pode ser nulo

ALTER TABLE turma -- alterando
ADD CONSTRAINT fk_turma_professor -- adicionando um anova regra/restrição no banco, nome da regra é "fk_turma_professor"
FOREIGN KEY (id_professor) -- diz que o id da tabela Turma será uma chave estrangeira
REFERENCES professor(id_professor); -- referenciando, diz que este ID devet corresponder a um professor que exista na tabela professsor
-- logo, nao vai ter como colocar na tabela TURMA, um id_professor que nao exista na tabela PROFESSOR

DESCRIBE turma; -- Conferindo a estrutura da TABELA TURMA, SE A COLUNA ID_PROFESSOR foi adicionada corretamente e se a alteração foi realizada.



-- um professor pode se4r responsável por varias turmas, mas cada turma possui um professor responsavel.

-- EXERCICIO 12

CREATE TABLE aluno ( -- criando tabela aluno
    id_aluno INT PRIMARY KEY, -- chave primária id_aluno, tipo inteiro, identifica o aluno, cada um tera id diferente
    nome VARCHAR(150) NOT NULL, -- nome ate 150 caracteres, nao pode ser nulo
    cpf CHAR(11) NOT NULL UNIQUE, -- cpf ATE 11 carcteres, obrigatorio, unico. nao vamos fazer calculos msm cpf sendo numero 
    data_nascimento DATE, -- armazenar uma data
    email VARCHAR(150) UNIQUE, -- ate 150 carcteres, unico 
    data_cadastro DATETIME, -- data e hora do cadastro
    ativo BOOLEAN DEFAULT TRUE -- o padrao começa como ativo sendo verdade
);

DESCRIBE aluno; -- descrevendo a estrutura da tabela

-- EXERCICIO 13

CREATE TABLE matricula ( -- tabela matricula
    id_aluno INT NOT NULL, -- idaluno tipo inteiro nao nulo, qual aluno esta sendo matriculado
    id_turma INT NOT NULL, -- id turma tipo inteiro nao nulo, toda matricula tem que informar uma turma
    data_matricula DATE NOT NULL, -- data obrigatorio
    situacao VARCHAR(20) NOT NULL, -- situacao 20 caracteres nao nulo, se esta ativa, cancelada

    PRIMARY KEY (id_aluno, id_turma), -- chave primaria composta. pois a matricula é identificada pelo aluno e turma.

    CONSTRAINT fk_matricula_aluno -- criando a restrição de nome fk_matricula_aluno
        FOREIGN KEY (id_aluno) -- id_aluno da tabela MATRICULA, é uma chave estrangeira. 
        REFERENCES aluno(id_aluno), -- esse id precisa da tabela ALUNO, nao da pra matricular um aluno que nao existe. 

    CONSTRAINT fk_matricula_turma --  criando a restrição de nome fk_matricula_turma
        FOREIGN KEY (id_turma)  -- id_turma da tabela MATRICULA, chave estrangeira, conecta a tabela TURMA
        REFERENCES turma(id_turma) -- nao podemos criar uma  matricula para uma turma que nao existe
);

DESCRIBE matricula; -- descrevendo minha tabela

-- eEXERCICIO 14

/*
Não precisou criar curso1, curso2 e curso3
dentro da tabela aluno porque um aluno pode participar
de várias turmas.

A relação entre ALUNO e TURMA é N:N.

Por isso, foi criada a tabela MATRICULA,
que permite registrar várias matrículas para cada aluno
sem criar novas colunas dentro da tabela ALUNO.
*/

DESCRIBE aluno; -- descrevendo a tabela aluno
DESCRIBE matricula; -- descrevendo a tabela matricula 



-- EXERCICIO 15 

-- CRIANDO O BANCO de treinamento

CREATE DATABASE dbTreinamentoCliente;

USE dbTreinamentoCliente;

-- criação inicial da tabela

CREATE TABLE cliente (
	id_cliente INT,
    nome VARCHAR(100), 
    cpf CHAR(11),
    ativo BOOLEAN
);


-- corrigindo a tabela 

ALTER TABLE cliente
ADD PRIMARY KEY (id_cliente); -- o id precisa ser o identificador da tabela

ALTER TABLE cliente
MODIFY nome VARCHAR(100) NOT NULL; -- modificando o tipo de dado nome, e colocando como obrogatório

ALTER TABLE cliente
MODIFY cpf CHAR(11) NOT NULL; -- tb o cpf tem que ser obrigatorio
-- MODIFY É USADO PARA ALTERAR A DEFINIÇÃO DA COLUNA , usamos MPDIFY para por NOT NULL por ser obrigatorio

ALTER TABLE cliente
ADD CONSTRAINT  uq_cliente_cpf UNIQUE (cpf); -- unique é uma restrição quew impede que dois clienes tenham o msm cpf
-- por isso,o nome uq cliente cpf é apenas o nome dado à restrição,para facilitar sua identificação
 

ALTER TABLE cliente
MODIFY ativo BOOLEAN DEFAULT TRUE;

DESCRibe cliente;


-- EXERCICIO 16 



