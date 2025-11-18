CREATE DATABASE IF NOT EXISTS focinho_e_bico_vet;
USE focinho_e_bico_vet;

-- TABELAS

CREATE TABLE tutor (
    idTutor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    data_nascimento DATE 
);

CREATE TABLE animal (
    idAnimal INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    data_nascimento DATE,
    sexo ENUM('M', 'F') NOT NULL,
    porte ENUM('Pequeno', 'Médio', 'Grande') NOT NULL,
    idTutor INT,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);

CREATE TABLE veterinario (
    idVeterinario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    CRMV VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE consulta (
    idConsulta INT AUTO_INCREMENT PRIMARY KEY,
    data_consulta DATETIME NOT NULL,
    diagnostico TEXT,
    observacoes TEXT,
    custo_aplicado DECIMAL(10,2),
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);

CREATE TABLE prescricao (
    idPrescricao INT AUTO_INCREMENT PRIMARY KEY,
    medicamento VARCHAR(100) NOT NULL,
    via_administracao ENUM('Oral','Tópica','Injetável') NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    instrucoes TEXT,
    idConsulta INT,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);

CREATE TABLE especialidade (
    idEspecialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE veterinario_especialidade (
    idVeterinario INT,
    idEspecialidade INT,
    PRIMARY KEY (idVeterinario, idEspecialidade),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario),
    FOREIGN KEY (idEspecialidade) REFERENCES especialidade(idEspecialidade)
);

CREATE TABLE agendamento (
    idAgendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL,
    status ENUM('Pendente', 'Confirmado', 'Cancelado') NOT NULL,
    observacoes TEXT,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);

CREATE TABLE procedimento (
    idProcedimento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL,
    descricao TEXT,
    duracao INT,
    valor DECIMAL(10,2) NOT NULL,
    idConsulta INT NOT NULL,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);

CREATE TABLE fatura (
    idFatura INT AUTO_INCREMENT PRIMARY KEY,
    data_emissao DATETIME NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    idTutor INT NOT NULL,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);

CREATE TABLE pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    data_pagamento DATETIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    tipo ENUM('Dinheiro','Cartao','Pix') NOT NULL,
    idFatura INT NOT NULL,
    FOREIGN KEY (idFatura) REFERENCES fatura(idFatura)
);

CREATE TABLE vacina (
    idVacina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    intervalo_dias INT NOT NULL
);

CREATE TABLE aplicacao_vacina (
    idAplicacaoVacina INT AUTO_INCREMENT PRIMARY KEY,
    data_aplicacao DATETIME NOT NULL,
    dose_reforco DATETIME,
    proxima_dose DATETIME,
    idVacina INT NOT NULL,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idVacina) REFERENCES vacina(idVacina),
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);


-- INSERTS

INSERT INTO tutor (nome, telefone, email, endereco, data_nascimento) VALUES
('Neil Lopes', '11999990001', 'neil@email.com', 'Rua A, 123', '1990-05-20'),
('Maria Julia', '11988880002', 'maria@email.com', 'Rua B, 456', '1985-03-15'),
('Carlos Silva', '11977770003', 'carlos@email.com', 'Rua C, 789', '1992-08-10'),
('Fernanda Lima', '11966660004', 'fernanda@email.com', 'Rua D, 321', '1998-12-25'),
('João Pedro', '11955550005', 'joao@email.com', 'Rua E, 654', '1980-01-30'),
('Ligabo', '11977060700', 'ligabo@gmail.com', 'Rua do Meio, 696', '1995-07-07');

INSERT INTO animal (nome, especie, raca, data_nascimento, sexo, porte, idTutor) VALUES
('Rex', 'Cachorro', 'Labrador', '2020-01-10', 'M', 'Grande', 1),
('Mimi', 'Gato', 'Siames', '2019-05-12', 'F', 'Pequeno', 2),
('Toby', 'Cachorro', 'Bulldog', '2018-03-15', 'M', 'Médio', 3),
('Luna', 'Gato', 'Persa', '2021-07-22', 'F', 'Pequeno', 4),
('Max', 'Cachorro', 'Vira-lata', '2017-11-30', 'M', 'Grande', 5),
('Keinho', 'Coelho', 'Coelho Leão', '2021-09-09', 'M', 'Pequeno', NULL);

INSERT INTO veterinario (nome, CRMV, telefone, email) VALUES
('Dr. Ricardo', 'CRMV12345', '11911112222', 'ricardo@vet.com'),
('Dra. Ana', 'CRMV23456', '11922223333', NULL),
('Dr. Paulo', 'CRMV34567', NULL, 'paulo@vet.com'),
('Dra. Mariana', 'CRMV45678', '11944445555', 'mariana@vet.com'),
('Dr. João', 'CRMV56789', '11955556666', NULL);

INSERT INTO especialidade (nome) VALUES
('Cardiologia'),
('Dermatologia'),
('Cirurgia Geral'),
('Clínico Geral');

INSERT INTO veterinario_especialidade (idVeterinario, idEspecialidade) VALUES
(1, 1), 
(1, 3), 
(2, 2), 
(4, 2), 
(5, 4);

INSERT INTO consulta (data_consulta, diagnostico, observacoes, custo_aplicado, idAnimal, idVeterinario) VALUES
('2025-10-01 10:00:00', 'Gripe canina', 'Tomar cuidado com temperatura', 200, 1, 1),
('2025-10-01 11:00:00', 'Vacinação felina', 'Dose reforço', 100, 2, 2),
('2025-10-02 14:00:00', 'Dermatite', 'Hidratar pele', 150, 3, 3),
('2025-10-02 15:00:00', 'Check-up geral', 'Atenção à dieta', 120, 4, 4),
('2025-10-03 09:00:00', NULL, 'Em observação', 80, 5, 5);

INSERT INTO prescricao (medicamento, via_administracao, dosagem, instrucoes, idConsulta) VALUES
('Remédio A', 'Oral', '1x/dia', 'Comer após o alimento', 1),
('Remédio B', 'Tópica', '2x/dia', 'Aplicar na pele', 2),
('Remédio C', 'Injetável', '1x/dia', 'Aplicar no consultório', 3),
('Remédio D', 'Oral', '3x/dia', 'Evitar banho', 4),
('Remédio E', 'Tópica', '2x/dia', 'Usar pomada', 5);

INSERT INTO agendamento (data_hora, status, observacoes, idAnimal, idVeterinario) VALUES
('2025-11-10 10:00:00', 'Pendente', NULL, 1, 1),
('2025-11-10 11:00:00', 'Confirmado', 'Cliente pediu urgência', 2, 2),
('2025-11-11 14:00:00', 'Cancelado', NULL, 3, 3),
('2025-11-12 15:00:00', 'Confirmado', NULL, 4, 4),
('2025-11-12 09:00:00', 'Pendente', 'Aguardando tutor', 5, 5);

INSERT INTO procedimento (tipo, descricao, duracao, valor, idConsulta) VALUES
('Cirurgia', 'Remoção de tumor', 90, 500.00, 1),
('Exame', 'Hemograma completo', 20, 120.00, 2),
('Vacinação', 'Vacina antirrábica', 15, 100.00, 3),
('Exame', 'Raio-X completo', 25, 200.00, 4),
('Limpeza dentária', 'Profilaxia oral', 45, 180.00, 5);

INSERT INTO fatura (data_emissao, valor_total, idTutor) VALUES
('2025-10-01 12:00:00', 500.00, 1),
('2025-10-01 12:00:00', 150.00, 2),
('2025-10-02 15:00:00', 100.00, 3),
('2025-10-02 16:00:00', 120.00, 4),
('2025-10-03 10:00:00', 200.00, 5);

INSERT INTO vacina (nome, intervalo_dias) VALUES
('Raiva', 365),
('Gripe', 180);

INSERT INTO aplicacao_vacina (data_aplicacao, dose_reforco, proxima_dose, idVacina, idAnimal, idVeterinario) VALUES
('2025-10-01 10:15:00', '2025-10-31 10:15:00', '2026-10-01 10:15:00', 1, 1, 1),
('2025-10-01 11:15:00', '2025-10-31 11:15:00', '2026-03-30 11:15:00', 2, 2, 2);


-- EXERCÍCIOS

/* 1. VIEW */
CREATE OR REPLACE VIEW vw_consultas AS
SELECT A.nome AS nome_animal, T.nome AS nome_tutor, C.data_consulta, C.diagnostico 
FROM consulta C
JOIN animal A ON C.idAnimal = A.idAnimal
JOIN tutor T ON A.idTutor = T.idTutor;

/* 2. STORED PROCEDURE */
DELIMITER //
CREATE PROCEDURE consultas_por_vet (IN vet_id INT)
BEGIN
    SELECT C.idConsulta, C.data_consulta, C.diagnostico, A.nome AS nome_animal, V.nome AS nome_veterinario
    FROM consulta C
    JOIN animal A ON C.idAnimal = A.idAnimal
    JOIN veterinario V ON C.idVeterinario = V.idVeterinario
    WHERE C.idVeterinario = vet_id
    ORDER BY C.data_consulta DESC;
END //
DELIMITER ;

/* 3. FUNCTION */
DELIMITER //
CREATE FUNCTION idade_tutor (data_nasc DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE idade INT;
    SELECT TIMESTAMPDIFF(YEAR, data_nasc, CURDATE()) INTO idade;
    RETURN idade;
END //
DELIMITER ;

/* 4. TRIGGER */
ALTER TABLE animal ADD COLUMN data_cadastro DATETIME;

DELIMITER //
CREATE TRIGGER tr_animal_data_cadastro
BEFORE INSERT ON animal
FOR EACH ROW
BEGIN
    SET NEW.data_cadastro = NOW();
END //
DELIMITER ;

INSERT INTO animal (nome, especie, raca, data_nascimento, sexo, porte, idTutor)
VALUES ('Nina', 'Cachorro', 'Poodle', '2022-02-01', 'F', 'Pequeno', 2);

/* 5. EVENT */
SET GLOBAL event_scheduler = ON;

ALTER TABLE fatura ADD COLUMN status ENUM('PAGA', 'PENDENTE', 'CANCELADA') DEFAULT 'PENDENTE' NOT NULL;

DELIMITER //
CREATE EVENT evt_limpeza_faturas_canceladas
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP + INTERVAL 1 MINUTE
DO
BEGIN
    DELETE FROM fatura
    WHERE status = 'CANCELADA' AND data_emissao < DATE_SUB(CURDATE(), INTERVAL 60 DAY);
END // 
DELIMITER ;