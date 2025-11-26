CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;


CREATE TABLE tb_categorias(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(255) NOT NULL,
    refrigerado BOOLEAN NOT NULL
);


CREATE TABLE tb_produtos(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    corte VARCHAR(255),
    peso_kg DECIMAL(6,2),
    preco DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);


INSERT INTO tb_categorias (tipo, refrigerado) VALUES 
('Bovino', true),
('Suíno', true),
('Aves', true),
('Embutidos', true),
('Temperados', false);


INSERT INTO tb_produtos (nome, corte, peso_kg, preco, categoria_id) VALUES 
('Picanha', 'Peça', 1.2, 120.00, 1),
('Costela', 'Ripa', 2.0, 60.00, 1),
('Linguiça', 'Toscana', 1.0, 25.00, 4),
('Frango Inteiro', 'Inteiro', 2.5, 40.00, 3),
('Bacon', 'Fatiado', 0.5, 30.00, 4),
('Cupim', 'Peça', 1.5, 75.00, 1),
('Chuleta', 'Bife', 1.0, 55.00, 1),
('Asinha', 'Tulipa', 1.0, 22.00, 3);


SELECT * FROM tb_produtos WHERE preco > 50.00;


SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;


SELECT * FROM tb_produtos WHERE nome LIKE '%C%';


SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id 
WHERE tb_categorias.tipo = 'Aves';