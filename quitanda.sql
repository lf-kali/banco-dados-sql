CREATE DATABASE db_quitanda;

USE db_quitanda;

CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL, /*not null define como obrigatório*/
    quantidade INT,
    data_validade DATE,
    preco DECIMAL(6,2),
    PRIMARY KEY(id)
);
DESCRIBE tb_produtos;

SELECT * FROM tb_produtos;

-- Inserindo dados na tabela

INSERT INTO tb_produtos (
	nome, 
    quantidade, 
    data_validade, 
    preco
) VALUES ("Manga", 40, '2025-11-26', 4.70), ("Laranja", 100, '2025-11-26', 3);

-- Selecionando dados na Tabela

SELECT * FROM tb_produtos;

SELECT nome, preco FROM tb_produtos;

SELECT * FROM tb_produtos WHERE id = 1;

SELECT * FROM tb_produtos WHERE nome in ("manga", "laranja");

SELECT * FROM tb_produtos WHERE id = 1 AND preco = 5.70; ;

SELECT * FROM tb_produtos WHERE preco < 4;

-- modificando estrutura de tabela

ALTER TABLE tb_produtos ADD descricao VARCHAR(255);

ALTER TABLE tb_produtos MODIFY preco DECIMAL(6, 2) NOT NULL;

-- Atualizando dados na Tabela

UPDATE tb_produtos SET preco = 1.00;

SET SQL_SAFE_UPDATES = 0;

-- Apagar DDL

DROP DATABASE db_quitanda;

UPDATE tb_produtos SET preco = CASE id 

WHEN 2 THEN 12.50 WHEN 3 THEN 23.20 END

WHERE id in(2,3);
 

