CREATE DATABASE db_rh;
USE db_rh;
CREATE TABLE tb_colaboradores(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(11) UNIQUE NOT NULL,
    salario DECIMAL(6,2) NOT NULL,
    cargo VARCHAR(255) NOT NULL,
    data_admissao DATE NOT NULL
);

INSERT INTO tb_colaboradores (nome, cpf, salario, cargo, data_admissao)
VALUES
('João', '12345678901', 8500.00, 'Gerente', '2023-01-01'),
('Simone', '12345687902', 6200.00, 'Supervisor', '2023-02-15'),
('Kleber', '12345786903', 3500.00, 'Talent Recruiter', '2023-03-10'),
('Giovana', '12346785904', 3500.00, 'Talent Recruiter', '2023-03-12'),
('Larissa', '12356784905', 4000.00, 'Analista de R&S', '2023-04-01'),
('Lucas', '12456783906', 4200.00, 'Analista de Benefícios', '2023-05-20'),
('martin', '12235343648', 1800.00, 'Estagiario', '2023-08-24');

SELECT * FROM tb_colaboradores WHERE salario > 2000;
SELECT * FROM tb_colaboradores WHERE salario < 2000;

select * from tb_colaboradores where id = 7;
UPDATE tb_colaboradores set salario = 3500, cargo = 'Talent Recruiter' WHERE id = 7;
select * from tb_colaboradores where id = 7;