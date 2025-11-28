CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

-- criando a tabela categorias

CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome_cat VARCHAR(255) NOT NULL,
	descricao VARCHAR(255)
);

SELECT * FROM tb_categorias;

INSERT INTO tb_categorias(nome_cat, descricao)
VALUES ("farmacos", "remédios, pomadas de propósito médico e outros"),
("cosmeticos", "produtos de cuidado pessoal"),
("higiene", "artigos de higiene "),
("Suplementos", "Artigos de suplementação alimentar");

INSERT INTO tb_categorias(nome_cat, descricao)
VALUES ("plan. familiar", "camisinhas/lubrificantes");

-- criando a tabela produtos

CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	marca VARCHAR(255) NOT NULL,
	quantidade INT,
	preco DECIMAL(5, 2) NOT NULL
);

SELECT * FROM tb_produtos;

-- criando relacionamento entre tabelas

ALTER TABLE tb_produtos ADD id_categoria BIGINT NOT NULL;

ALTER TABLE tb_produtos ADD CONSTRAINT fk_produtos_categorias
FOREIGN KEY(id_categoria) REFERENCES tb_categorias(id);

-- adicionando produtos
INSERT INTO tb_produtos(nome, marca, quantidade, preco, id_categoria)
VALUES ("creme hidratante", "dove", 40, 49.9, 2),
("creme para pentear", "skala", 50, 35.2, 2 ),
("alprazolam", "neoquimica", 80, 35.40, 1),
("paracetamol", "eurofarma", 200, 22, 1),
("sabonete", "palmolive", 230, 2.5, 3),
("shampoo", "seda", 40, 16.5, 3),
("whey protein", "max titanium", 20, 160, 4),
("creatina", "max titanium", 20, 54.2, 4);

INSERT INTO tb_produtos(nome, marca, quantidade, preco, id_categoria)
VALUES ("camisinha", "jontex", 100, 22.30, 5),
("lubrificante", "k-med", 100, 15.20, 5);

-- selecionando produtos

SELECT * FROM tb_produtos WHERE preco > 50;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5 AND 60;

SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT nome, marca, quantidade, preco, tb_categorias.nome_cat, tb_categorias.descricao FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.id_categoria = tb_categorias.id;

SELECT nome, marca, quantidade, preco, tb_categorias.nome_cat, tb_categorias.descricao FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.id_categoria = tb_categorias.id 
WHERE nome_cat = "cosmeticos";
