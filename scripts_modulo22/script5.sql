CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    departamento VARCHAR(255) NOT NULL,
    entrega_rapida BOOLEAN NOT NULL
);

CREATE TABLE tb_produtos(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    marca VARCHAR(255) NOT NULL,
    estoque INT NOT NULL,
    preco DECIMAL(8,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (departamento, entrega_rapida) VALUES 
('Hidráulica', true),
('Elétrica', true),
('Ferramentas', true),
('Pisos', false),
('Tintas', true);

INSERT INTO tb_produtos (nome, marca, estoque, preco, categoria_id) VALUES 
('Cimento', 'Votoran', 100, 35.00, 4),
('Chuveiro', 'Lorenzetti', 50, 120.00, 1),
('Furadeira', 'Bosch', 20, 350.00, 3),
('Torneira', 'Deca', 30, 80.00, 1),
('Cabo 10mm', 'Sil', 200, 140.00, 2),
('Piso Cerâmico', 'Portinari', 500, 60.00, 4),
('Tinta Branca', 'Suvinil', 40, 110.00, 5),
('Martelo', 'Tramontina', 60, 45.00, 3);

SELECT * FROM tb_produtos WHERE preco > 100.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT * FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id 
WHERE tb_categorias.departamento = 'Hidráulica';