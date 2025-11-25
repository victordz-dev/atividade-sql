CREATE DATABASE db_escola;
USE db_escola;
CREATE TABLE tb_alunos(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR (255) NOT NULL,
    rm INT UNIQUE NOT NULL,
    cpf VARCHAR (11) UNIQUE NOT NULL,
    ano INT NOT NULL,
    sala INT NOT NULL,
    nota_final DECIMAL (4, 2)
);

INSERT INTO tb_alunos (nome, rm, cpf, ano, sala, nota_final)
VALUES
('Mariana Silva', 10501, '12345678901', 3, 101, 9.50),
('Pedro Santos', 10502, '23456789012', 3, 101, 7.20),
('Beatriz Costa', 20104, '34567890123', 2, 205, 5.50),
('Lucas Oliveira', 20105, '45678901234', 2, 205, 8.00),
('Fernanda Lima', 30201, '56789012345', 1, 302, 10.00),
('Rafael Souza', 30202, '67890123456', 1, 302, 4.50),
('Gabriel Pereira', 10503, '78901234567', 3, 101, 6.80),
('Juliana Alves', 20106, '89012345678', 2, 205, NULL);

SELECT * FROM tb_alunos WHERE nota_final > 7.0;
SELECT * FROM tb_alunos WHERE nota_final < 7.0;

SELECT * FROM tb_alunos WHERE nota_final IS NULL;
UPDATE tb_alunos SET nota_final = 9.5 WHERE id = 8;
SELECT * FROM tb_alunos WHERE id = 8;