-- init

CREATE DATABASE db_estudantes;

USE db_estudantes;

CREATE TABLE tb_estudantes(
	id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
	data_nascimento DATE NOT NULL,
	ano INT NOT NULL,
	turma VARCHAR(255) NOT NULL,
	nota DECIMAL(4, 2) NOT NULL,
	PRIMARY KEY(id)
);

SELECT * FROM tb_estudantes;

-- inserindo informações

INSERT INTO tb_estudantes(nome, data_nascimento, ano, turma, nota)
VALUES ("João", '2011-03-05', 9, "9a", 8.5),
("Maria", '2014-09-08', 5, "5b", 7),
("Fulano", '2013-02-03', 7, "7b", 6.8),
("Fulana", '2012-03-28', 8, "8c", 5.4),
("Ciclano", '2012-10-30', 7, "7a", 9),
("Ciclana", '2010-10-20', 8, "8c", 10),
("Beltrano", '2012-06-04', 6, "6c", 9),
("Beltrana", '2013-05-27', 7, "7b", 5);


SELECT * FROM tb_estudantes WHERE nota > 7;

SELECT * FROM tb_estudantes WHERE nota < 7;

UPDATE tb_estudantes SET nota = 7 WHERE nota >= 6.5;
