CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    area VARCHAR(255) NOT NULL,
    nivel VARCHAR(50) NOT NULL
);

CREATE TABLE tb_cursos(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    duracao_horas INT NOT NULL,
    professor VARCHAR(255) NOT NULL,
    preco DECIMAL(8,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (area, nivel) VALUES 
('Programação', 'Iniciante'),
('Programação', 'Avançado'),
('Design', 'Intermediário'),
('Marketing', 'Iniciante'),
('Dados', 'Avançado');

INSERT INTO tb_cursos (nome, duracao_horas, professor, preco, categoria_id) VALUES 
('Java Fundamentos', 40, 'José', 450.00, 1),
('Java Avançado', 60, 'Maria', 750.00, 2),
('JavaScript Front-end', 30, 'João', 550.00, 1),
('UX Design', 20, 'Ana', 600.00, 3),
('Marketing Digital', 15, 'Carlos', 300.00, 4),
('Python para Dados', 50, 'Fernanda', 800.00, 5),
('Spring Boot', 35, 'Roberto', 900.00, 2),
('Photoshop', 10, 'Julia', 250.00, 3);

SELECT * FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE '%J%';

SELECT * FROM tb_cursos INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id;

SELECT * FROM tb_cursos 
INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id 
WHERE tb_categorias.area = 'Programação';