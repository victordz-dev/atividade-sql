CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    habilidade VARCHAR(255) NOT NULL
);

CREATE TABLE tb_personagens(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    nivel INT NOT NULL,
    ataque INT NOT NULL,
    defesa INT NOT NULL,
    classe_id BIGINT NOT NULL,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, habilidade) VALUES 
('Guerreiro', 'Perícia em Armas'),
('Mago', 'Bola de Fogo'),
('Arqueiro', 'Precisão'),
('Ladino', 'Furtividade'),
('Clérigo', 'Cura');

INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id) VALUES 
('Conan', 50, 2500, 1800, 1),
('Gandalf', 100, 3000, 1200, 2),
('Legolas', 45, 2100, 1100, 3),
('Garrett', 30, 1800, 900, 4),
('Uther', 60, 1500, 2200, 5),
('Ciri', 55, 2600, 1500, 1),
('Merlin', 90, 2900, 800, 2),
('Robin', 40, 1900, 1300, 3);

SELECT * FROM tb_personagens WHERE ataque > 2000;


SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;


SELECT * FROM tb_personagens WHERE nome LIKE '%C%';


SELECT * FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id 
WHERE tb_classes.nome = 'Arqueiro';