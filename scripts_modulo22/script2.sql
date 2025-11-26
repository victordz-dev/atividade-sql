CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(255) NOT NULL,
    tamanho VARCHAR(50) NOT NULL
);

CREATE TABLE tb_pizzas(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    ingredientes TEXT NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, tamanho) VALUES 
('Salgada', 'Grande'),
('Salgada', 'Broto'),
('Doce', 'Grande'),
('Doce', 'Broto'),
('Vegana', 'Grande');


INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, preco, categoria_id) VALUES 
('Mussarela', 'Queijo e tomate', true, 48.00, 1),
('Calabresa', 'Calabresa e cebola', false, 40.00, 1),
('Margherita', 'Manjericão e tomate', true, 60.00, 1),
('Brigadeiro', 'Chocolate e granulado', false, 55.00, 3),
('Romeu e Julieta', 'Queijo e goiabada', true, 65.00, 3),
('Cogumelos', 'Shimeji e shitake', false, 70.00, 5),
('Portuguesa', 'Ovo, ervilha e presunto', true, 52.00, 1),
('Banana', 'Banana e canela', false, 35.00, 4);


SELECT * FROM tb_pizzas WHERE preco > 45.00;


SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';


SELECT * FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id 
WHERE tb_categorias.tipo = 'Doce';