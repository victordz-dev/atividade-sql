CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;


CREATE TABLE tb_categorias(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);


CREATE TABLE tb_produtos(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    quantidade INT NOT NULL,
    laboratorio VARCHAR(255) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);


INSERT INTO tb_categorias (nome, descricao) VALUES 
('Medicamento', 'Remédios em geral'),
('Cosmético', 'Produtos de beleza'),
('Higiene', 'Higiene pessoal'),
('Vitamina', 'Suplementos'),
('Infantil', 'Produtos para bebês');


INSERT INTO tb_produtos (nome, quantidade, laboratorio, preco, categoria_id) VALUES 
('Cewin', 100, 'Sanofi', 25.00, 4),
('Dipirona', 200, 'Medley', 8.00, 1),
('Shampoo', 50, 'Pantene', 22.00, 3),
('Protetor Solar', 30, 'La Roche', 80.00, 2),
('Fralda', 100, 'Pampers', 65.00, 5),
('Creme Facial', 40, 'Nivea', 55.00, 2),
('Omega 3', 60, 'Sidney Oliveira', 70.00, 4),
('Sabonete', 150, 'Dove', 5.50, 3);


SELECT * FROM tb_produtos WHERE preco > 50.00;


SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id 
WHERE tb_categorias.nome = 'Cosmético';