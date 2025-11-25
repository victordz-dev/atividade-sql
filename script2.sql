CREATE DATABASE db_ecommerce;
USE db_ecommerce;
CREATE TABLE tb_produtos(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR (255) NOT NULL,
    preco DECIMAL (10, 2) NOT NULL,
    estoque INT NOT NULL,
    peso DECIMAL (8, 2) NOT NULL,
    categoria VARCHAR(255)
);

INSERT INTO tb_produtos (nome, preco, estoque, peso, categoria)
VALUES
('Notebook Gamer Dell', 4500.00, 10, 2.50, 'Eletrônicos'),
('Smartphone Samsung Galaxy', 1899.90, 50, 0.18, 'Eletrônicos'),
('Cadeira de Escritório Ergonômica', 850.00, 15, 12.00, 'Móveis'),
('Fone de Ouvido Bluetooth', 120.50, 200, 0.05, 'Acessórios'),
('Monitor 27 Polegadas', 1200.00, 20, 4.50, 'Eletrônicos'),
('Teclado Mecânico RGB', 250.00, 35, 0.90, 'Periféricos'),
('Camiseta Básica Algodão', 49.90, 100, 0.20, 'Vestuário'),
('Garrafa Térmica Inox', 85.00, 60, 0.35, 'Utilidades'),
('Livro Engenharia de Software', 120.00, 30, 0.80, 'Livros'),
('Mouse Sem Fio', 65.00, 80, 0.10, 'Periféricos');


SELECT * FROM tb_produtos WHERE preco > 500;
SELECT * FROM tb_produtos WHERE preco < 500;

select * from tb_produtos where id = 5;
UPDATE tb_produtos set preco = 1000 WHERE id = 5;
select * from tb_produtos where id = 5;