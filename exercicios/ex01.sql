-- init

CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE tb_colaboradores(
	id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
	setor VARCHAR(255) NOT NULL,
	cargo VARCHAR(255) NOT NULL,
	salario DECIMAL(7, 2),
	PRIMARY KEY(id)
);

SELECT * FROM tb_colaboradores

-- inserindo data de entrada na estrutura

ALTER TABLE tb_colaboradores ADD data_entrada DATE;

-- inserindo colaboradores

INSERT INTO tb_colaboradores(nome, setor, cargo, salario)
VALUES ("Enrique", "TI", "Desenvolvedor Pleno", 6500),
("Mariana", "Marketing", "Redatora", 3200),
("Pedro", "RH", "Auxiliar de RH", 2895.98),
("Ana", "Almoxarifado", "Trabalhador Polivalente", 1652.34),
("Carlos", "Segurança", "Vigilante", 1923.45),
("Monalisa", "Limpeza", "Aux. servicos gerais", 1621.19);

UPDATE tb_colaboradores SET data_entrada = CASE id
WHEN 1 THEN '2020-05-01'
WHEN 2 THEN '2019-08-02'
WHEN 3 THEN '2025-03-20'
WHEN 4 THEN '2024-09-03'
WHEN 5 THEN '2023-08-28'
WHEN 6 THEN '2025-01-19'
END 
WHERE id IN(1, 2, 3, 4, 5, 6);

SELECT * FROM tb_colaboradores WHERE salario > 2000;

SELECT * FROM tb_colaboradores WHERE salario < 2000;

