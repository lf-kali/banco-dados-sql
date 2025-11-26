-- init

CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL ,
	marca VARCHAR(255) NOT NULL,
	categoria VARCHAR(255) NOT NULL,
	preco DECIMAL(6, 2) NOT NULL,
	PRIMARY KEY(id)
);

DESCRIBE tb_produtos;

SELECT * FROM tb_produtos;


-- adicionando dados

INSERT INTO tb_produtos(nome, marca, categoria, preco)
VALUES ("Playstation 5", "Sony", "Consoles", 2800),
("Lenovo Thinkpad T14s 2nd gen", "Lenovo", "Notebooks", 4580),
("Xeon E5 2650 v2", "Intel", "Processadores", 250),
("Pasta Térmica Alto Desempenho Snowdog Husky 12,8w/m.k 30g", "Risemode", "Manutencao", 256.49),
("Monitor Gamer DESTINY 25 240Hz 0,5ms FreeSync Premium 25G3ZM", "AOC", "Monitores", 1099),
("Kit Amd Ryzen 7 5700x + B550m Aorus Elite AM4 + 16gb 3200mhz", "Diversos", "Kit upgrade", 2649),
("SSD 480GB SATA lll M.2 2280", "WD Green", "SSD", 199.99 ),
("Álcool isopropílico 99% 1L", "Implastec", "Manutencao", 45.90);


SELECT * FROM tb_produtos WHERE preco > 500;

SELECT * FROM tb_produtos WHERE preco < 500;

UPDATE tb_produtos SET preco = preco - 500 WHERE preco > 2500; 
