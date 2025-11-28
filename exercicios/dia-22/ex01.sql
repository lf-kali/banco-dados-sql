CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_personagens(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	elemento VARCHAR(255) NOT NULL,
	atk INT NOT NULL,
	def INT NOT NULL
	
);

SELECT * FROM tb_personagens;

-- criando tabela de classes

CREATE TABLE tb_classes(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL
);


SELECT * FROM tb_classes;

INSERT INTO tb_classes (nome)
VALUES ("Cavaleiro"),
("Mago"),
("Andarilho"),
("Confessor"),
("Samurai"),
("Piromante"),
("Arqueiro"),
("Necromante");

-- adicionando mais um atributo

ALTER TABLE tb_classes ADD item_inicial VARCHAR(255);

-- PREENCHEDO ATRIBUTO EM CADA CLASSE

UPDATE tb_classes SET item_inicial = "espada reta" WHERE id = 1;
UPDATE tb_classes SET item_inicial = "cajado" WHERE id = 2;
UPDATE tb_classes SET item_inicial = "espada grande" WHERE id = 3;
UPDATE tb_classes SET item_inicial = "selo do confessor" WHERE id = 4;
UPDATE tb_classes SET item_inicial = "katana" WHERE id = 5;
UPDATE tb_classes SET item_inicial = "chama de espirito fraco" WHERE id = 6;
UPDATE tb_classes SET item_inicial = "arco de aprendiz" WHERE id = 7;
UPDATE tb_classes SET item_inicial = "livro de ritos funerários" WHERE id = 8;


-- Criando o relacionamento

ALTER TABLE tb_personagens ADD id_classe BIGINT;

ALTER TABLE tb_personagens ADD CONSTRAINT fk_personagens_classes
FOREIGN KEY(id_classe) REFERENCES tb_classes(id);

-- adicionando personagens

INSERT INTO tb_personagens(nome, elemento, atk, def, id_classe)
VALUES ("Felipe, o destruidor de conexões", "raio", 2000, 200, 8),
("Fulanosuke queixo dourado", "fogo", 4000, 2500, 5),
("Ciclanus, matador de deuses ", "terra", 5000, 3000, 3),
("Robin capuz verde", "ar", 1500, 300, 7),
("São Beltran", "luz", 1800, 2500, 4),
("Vitrandir", "Água", 2490, 1390, 2),
("Marduk, o deus esquecido", "Escuridão", 6000, 2000, 6),
("Sir Fulanot", "Luz", 5010, 1992, 1);


-- buscando dados

SELECT * FROM tb_personagens WHERE atk > 2000;

SELECT * FROM tb_personagens WHERE def BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%c%";

SELECT tb_personagens.nome, elemento, atk, def, tb_classes.nome, tb_classes.item_inicial FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.id_classe = tb_classes.id;

SELECT tb_personagens.nome, elemento, atk, def, tb_classes.nome, tb_classes.item_inicial FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.id_classe = tb_classes.id
WHERE tb_classes.nome = "arqueiro";