CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome_categoria VARCHAR(255) NOT NULL
);

ALTER TABLE tb_categorias ADD descricao VARCHAR(255);

SELECT * FROM tb_categorias;

-- criando tb_pizzas

CREATE TABLE tb_pizzas(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	sabor VARCHAR(255) NOT NULL,
	preco DECIMAL(5, 2) NOT NULL,
	ingredientes VARCHAR(255) NOT NULL,
	acompanha_refrigerante BIT NOT NULL
);

SELECT * FROM tb_pizzas;

-- criando o relacionamento

ALTER TABLE tb_pizzas ADD id_categoria BIGINT;

ALTER TABLE tb_pizzas ADD CONSTRAINT fk_pizzas_categorias
FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id);

-- inserindo categorias

INSERT INTO tb_categorias(nome_categoria, descricao)
VALUES ("vegana", "Sem produtos de origem animal"),
("sem gluten", "Sem produtos com glúten"),
("kosher", "feita com ingredientes kosher"),
("halal", "feita com ingredientes halal"),
("Sem sódio", "pizza feita com sal de potássio");

INSERT INTO tb_categorias(nome_categoria, descricao)
VALUES ("Comum", "Sem restrição alimentar");

-- inserindo sabores

INSERT INTO tb_pizzas(sabor, preco, ingredientes, acompanha_refrigerante, id_categoria)
VALUES ("Calabresa", 40, "calabresa fatiada, cebola, mussarela, orégano, molho de tomate", 1, 6),
("quatro queijos vegana", 65.99, "mussarela vegana de castanha-de-caju, cheddar vegano (à base vegetal), parmesão vegano de castanha-de-caju, catupiry vegano (cremoso vegetal), molho de tomate", 0, 1),
("mussarela kosher", 120, "mussarela Chalav Israel (mussarela feita com leite supervisionado), molho de tomate, azeitonas pretas, orégano, massa de pizza feita sem gordura animal", 1, 3),
("frango com catupiry sem glúten", 70, "frango desfiado temperado, catupiry tradicional, cebola picada (opcional), orégano, molho de tomate, massa de pizza sem glúten", 1, 2),
("Escarola halal", 90, "escarola refogada, alho, azeite, azeitonas pretas, mussarela halal, molho de tomate, orégano", 0, 4),
("pepperoni sem sódio", 49.8, "pepperoni sem sódio, mussarela, molho de tomate, orégano, massa de pizza", 1, 5),
("Frango com catupiry", 80, "frango desfiado temperado, catupiry, cebola picada (opcional), orégano, molho de tomate, mussarela (opcional)", 0, 6),
("brócolis", 47.5, "brócolis cozido no vapor, mussarela, alho salteado no azeite, molho de tomate, orégano", 1, 6);

SELECT * FROM tb_pizzas WHERE preco > 45;

SELECT * FROM tb_pizzas WHERE sabor LIKE "%m%";

SELECT tb_pizzas.id, sabor, preco, ingredientes, tb_categorias.nome_categoria FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.id_categoria = tb_categorias.id;

SELECT tb_pizzas.id, sabor, preco, ingredientes, tb_categorias.nome_categoria FROM tb_pizzas
INNER JOIN tb_categorias ON tb_pizzas.id_categoria = tb_categorias.id
WHERE nome_categoria = "comum";


