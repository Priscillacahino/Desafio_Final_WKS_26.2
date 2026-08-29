-- =============================================================
-- DESAFIO FINAL WKS 26.2 - CLÍNICACARE
-- Tema de Machine Learning: Análise de Risco de Inadimplência
-- Script completo: DDL, DML, UPDATE e DQL
-- =============================================================

DROP DATABASE IF EXISTS clinica_care;
CREATE DATABASE clinica_care CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE clinica_care;

-- 1. DDL - criação das tabelas
CREATE TABLE pacientes (
 id_paciente INT PRIMARY KEY AUTO_INCREMENT, nome_completo VARCHAR(120) NOT NULL, cpf VARCHAR(14) NOT NULL UNIQUE,
 data_nascimento DATE NOT NULL, genero VARCHAR(20), endereco VARCHAR(180), telefone VARCHAR(20), email VARCHAR(120) UNIQUE,
 tipo_plano ENUM('Particular','Convênio X','Convênio Y') NOT NULL, data_cadastro DATE NOT NULL
);
CREATE TABLE medicos (
 id_medico INT PRIMARY KEY AUTO_INCREMENT, nome_completo VARCHAR(120) NOT NULL, crm VARCHAR(30) NOT NULL UNIQUE, telefone VARCHAR(20),
 email VARCHAR(120) UNIQUE, status_medico VARCHAR(20) NOT NULL, horario_base VARCHAR(30), data_cadastro DATE NOT NULL
);
CREATE TABLE especialidades (
 id_especialidade INT PRIMARY KEY AUTO_INCREMENT, nome VARCHAR(80) NOT NULL UNIQUE, descricao VARCHAR(220), valor_referencia DECIMAL(10,2) NOT NULL,
 duracao_minutos INT NOT NULL, setor VARCHAR(50), status_especialidade VARCHAR(20), data_cadastro DATE NOT NULL
);
CREATE TABLE medico_especialidade (
 id_medico_especialidade INT PRIMARY KEY AUTO_INCREMENT, id_medico INT NOT NULL, id_especialidade INT NOT NULL, data_inicio DATE NOT NULL,
 principal TINYINT(1) NOT NULL DEFAULT 0, tipo_vinculo VARCHAR(30), status_vinculo VARCHAR(20), observacao VARCHAR(180),
 CONSTRAINT fk_me_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico),
 CONSTRAINT fk_me_especialidade FOREIGN KEY (id_especialidade) REFERENCES especialidades(id_especialidade),
 UNIQUE(id_medico,id_especialidade)
);
CREATE TABLE consultas (
 id_consulta INT PRIMARY KEY AUTO_INCREMENT, id_paciente INT NOT NULL, id_medico INT NOT NULL, id_especialidade INT NOT NULL,
 data_consulta DATE NOT NULL, hora_consulta TIME NOT NULL, status_consulta ENUM('Agendada','Realizada','Cancelada','Faltou') NOT NULL,
 valor_consulta DECIMAL(10,2) NOT NULL, modalidade VARCHAR(30), observacao VARCHAR(200),
 CONSTRAINT fk_cons_paciente FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
 CONSTRAINT fk_cons_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico),
 CONSTRAINT fk_cons_especialidade FOREIGN KEY (id_especialidade) REFERENCES especialidades(id_especialidade)
);
CREATE TABLE prontuarios (
 id_prontuario INT PRIMARY KEY AUTO_INCREMENT, id_consulta INT NOT NULL UNIQUE, id_paciente INT NOT NULL, id_medico INT NOT NULL, data_registro DATE NOT NULL,
 anotacoes TEXT NOT NULL, diagnostico VARCHAR(220), conduta VARCHAR(220), alergias VARCHAR(180), observacao VARCHAR(220),
 CONSTRAINT fk_pront_consulta FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta),
 CONSTRAINT fk_pront_paciente FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
 CONSTRAINT fk_pront_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);
CREATE TABLE prescricoes (
 id_prescricao INT PRIMARY KEY AUTO_INCREMENT, id_prontuario INT NOT NULL, id_paciente INT NOT NULL, id_medico INT NOT NULL, medicamento VARCHAR(120) NOT NULL,
 dosagem VARCHAR(60), frequencia VARCHAR(80), duracao VARCHAR(60), data_prescricao DATE NOT NULL, orientacoes VARCHAR(220),
 CONSTRAINT fk_presc_pront FOREIGN KEY (id_prontuario) REFERENCES prontuarios(id_prontuario),
 CONSTRAINT fk_presc_paciente FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
 CONSTRAINT fk_presc_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);
CREATE TABLE pagamentos (
 id_pagamento INT PRIMARY KEY AUTO_INCREMENT, id_consulta INT NOT NULL, id_paciente INT NOT NULL, valor DECIMAL(10,2) NOT NULL, data_vencimento DATE NOT NULL,
 data_pagamento DATE NULL, metodo ENUM('Dinheiro','Cartão','Pix') NOT NULL, status_pagamento ENUM('Pendente','Pago','Cancelado') NOT NULL,
 dias_atraso INT NOT NULL DEFAULT 0, observacao VARCHAR(220),
 CONSTRAINT fk_pag_consulta FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta),
 CONSTRAINT fk_pag_paciente FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente)
);

-- 2. DML - inserção de dados realistas
INSERT INTO pacientes (id_paciente, nome_completo, cpf, data_nascimento, genero, endereco, telefone, email, tipo_plano, data_cadastro) VALUES
(1, 'Ana Beatriz Silva', '123.456.789-01', '1995-03-14', 'Feminino', 'João Pessoa - PB', '8399991001', 'ana.silva@email.com', 'Particular', '2026-01-10'),
(2, 'Bruno Oliveira Lima', '234.567.890-12', '1988-07-22', 'Masculino', 'Cabedelo - PB', '8399991002', 'bruno.lima@email.com', 'Convênio X', '2026-01-12'),
(3, 'Carla Mendes Souza', '345.678.901-23', '1979-11-05', 'Feminino', 'João Pessoa - PB', '8399991003', 'carla.souza@email.com', 'Convênio Y', '2026-01-15'),
(4, 'Diego Santos Rocha', '456.789.012-34', '2001-01-19', 'Masculino', 'Bayeux - PB', '8399991004', 'diego.rocha@email.com', 'Particular', '2026-01-18'),
(5, 'Eduarda Alves Costa', '567.890.123-45', '1992-06-30', 'Feminino', 'João Pessoa - PB', '8399991005', 'eduarda.costa@email.com', 'Convênio X', '2026-01-20'),
(6, 'Felipe Gomes Araújo', '678.901.234-56', '1985-09-12', 'Masculino', 'Conde - PB', '8399991006', 'felipe.araujo@email.com', 'Convênio Y', '2026-01-22'),
(7, 'Gabriela Nunes Melo', '789.012.345-67', '1998-12-03', 'Feminino', 'João Pessoa - PB', '8399991007', 'gabriela.melo@email.com', 'Particular', '2026-01-25'),
(8, 'Henrique Barros Dias', '890.123.456-78', '1974-04-17', 'Masculino', 'Cabedelo - PB', '8399991008', 'henrique.dias@email.com', 'Convênio X', '2026-01-27'),
(9, 'Isabela Freire Ramos', '901.234.567-89', '2003-08-09', 'Feminino', 'João Pessoa - PB', '8399991009', 'isabela.ramos@email.com', 'Convênio Y', '2026-02-01'),
(10, 'João Pedro Martins', '012.345.678-90', '1990-10-25', 'Masculino', 'Santa Rita - PB', '8399991010', 'joao.martins@email.com', 'Particular', '2026-02-03'),
(11, 'Karina Lopes Vieira', '111.222.333-44', '1982-02-16', 'Feminino', 'João Pessoa - PB', '8399991011', 'karina.vieira@email.com', 'Convênio X', '2026-02-05'),
(12, 'Lucas Ferreira Pinto', '222.333.444-55', '1996-05-28', 'Masculino', 'Conde - PB', '8399991012', 'lucas.pinto@email.com', 'Convênio Y', '2026-02-08'),
(13, 'Mariana Castro Leal', '333.444.555-66', '1987-03-07', 'Feminino', 'João Pessoa - PB', '8399991013', 'mariana.leal@email.com', 'Particular', '2026-02-10'),
(14, 'Nicolas Ribeiro Sá', '444.555.666-77', '1999-07-11', 'Masculino', 'Cabedelo - PB', '8399991014', 'nicolas.sa@email.com', 'Convênio X', '2026-02-12'),
(15, 'Patrícia Monteiro Luz', '555.666.777-88', '1977-09-21', 'Feminino', 'João Pessoa - PB', '8399991015', 'patricia.luz@email.com', 'Convênio Y', '2026-02-15');
INSERT INTO medicos (id_medico, nome_completo, crm, telefone, email, status_medico, horario_base, data_cadastro) VALUES
(1, 'Marcos Almeida', 'CRM-PB 10001', '8398882001', 'medico1@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(2, 'Renata Farias', 'CRM-PB 10002', '8398882002', 'medico2@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(3, 'Paulo Henrique', 'CRM-PB 10003', '8398882003', 'medico3@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(4, 'Juliana Moura', 'CRM-PB 10004', '8398882004', 'medico4@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(5, 'Ricardo Tavares', 'CRM-PB 10005', '8398882005', 'medico5@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(6, 'Camila Dantas', 'CRM-PB 10006', '8398882006', 'medico6@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(7, 'André Queiroz', 'CRM-PB 10007', '8398882007', 'medico7@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(8, 'Fernanda Braga', 'CRM-PB 10008', '8398882008', 'medico8@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(9, 'Gustavo Paes', 'CRM-PB 10009', '8398882009', 'medico9@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(10, 'Larissa Coutinho', 'CRM-PB 10010', '8398882010', 'medico10@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(11, 'Eduardo Sales', 'CRM-PB 10011', '8398882011', 'medico11@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(12, 'Bianca Nóbrega', 'CRM-PB 10012', '8398882012', 'medico12@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(13, 'Rafael Torres', 'CRM-PB 10013', '8398882013', 'medico13@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(14, 'Mônica Cavalcanti', 'CRM-PB 10014', '8398882014', 'medico14@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05'),
(15, 'Sérgio Lins', 'CRM-PB 10015', '8398882015', 'medico15@clinicacare.com.br', 'Ativo', '08:00-17:00', '2026-01-05');
INSERT INTO especialidades (id_especialidade, nome, descricao, valor_referencia, duracao_minutos, setor, status_especialidade, data_cadastro) VALUES
(1, 'Cardiologia', 'Avaliação do sistema cardiovascular', 280.0, 45, 'Bloco A', 'Ativa', '2026-01-01'),
(2, 'Dermatologia', 'Cuidados com pele, cabelos e unhas', 220.0, 30, 'Bloco B', 'Ativa', '2026-01-01'),
(3, 'Pediatria', 'Atendimento de crianças e adolescentes', 200.0, 30, 'Bloco A', 'Ativa', '2026-01-01'),
(4, 'Ortopedia', 'Diagnóstico e tratamento musculoesquelético', 260.0, 40, 'Bloco C', 'Ativa', '2026-01-01'),
(5, 'Ginecologia', 'Saúde da mulher', 240.0, 40, 'Bloco B', 'Ativa', '2026-01-01'),
(6, 'Neurologia', 'Doenças do sistema nervoso', 320.0, 50, 'Bloco C', 'Ativa', '2026-01-01'),
(7, 'Endocrinologia', 'Distúrbios hormonais e metabólicos', 250.0, 40, 'Bloco A', 'Ativa', '2026-01-01'),
(8, 'Oftalmologia', 'Saúde dos olhos e visão', 230.0, 30, 'Bloco B', 'Ativa', '2026-01-01'),
(9, 'Psiquiatria', 'Saúde mental e transtornos psiquiátricos', 300.0, 50, 'Bloco C', 'Ativa', '2026-01-01'),
(10, 'Clínica Geral', 'Avaliação clínica inicial', 180.0, 30, 'Bloco A', 'Ativa', '2026-01-01'),
(11, 'Gastroenterologia', 'Sistema digestivo', 270.0, 40, 'Bloco B', 'Ativa', '2026-01-01'),
(12, 'Urologia', 'Sistema urinário e saúde masculina', 260.0, 40, 'Bloco C', 'Ativa', '2026-01-01'),
(13, 'Reumatologia', 'Doenças articulares e autoimunes', 290.0, 45, 'Bloco A', 'Ativa', '2026-01-01'),
(14, 'Pneumologia', 'Doenças respiratórias', 270.0, 40, 'Bloco B', 'Ativa', '2026-01-01'),
(15, 'Nutrologia', 'Avaliação nutricional médica', 210.0, 35, 'Bloco C', 'Ativa', '2026-01-01');
INSERT INTO medico_especialidade (id_medico_especialidade, id_medico, id_especialidade, data_inicio, principal, tipo_vinculo, status_vinculo, observacao) VALUES
(1, 1, 1, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 1'),
(2, 2, 2, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 2'),
(3, 3, 3, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 3'),
(4, 4, 4, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 4'),
(5, 5, 5, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 5'),
(6, 6, 6, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 6'),
(7, 7, 7, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 7'),
(8, 8, 8, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 8'),
(9, 9, 9, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 9'),
(10, 10, 10, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 10'),
(11, 11, 11, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 11'),
(12, 12, 12, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 12'),
(13, 13, 13, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 13'),
(14, 14, 14, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 14'),
(15, 15, 15, '2026-01-05', 1, 'Titular', 'Ativo', 'Vínculo principal do médico 15');
INSERT INTO consultas (id_consulta, id_paciente, id_medico, id_especialidade, data_consulta, hora_consulta, status_consulta, valor_consulta, modalidade, observacao) VALUES
(1, 1, 4, 4, '2026-03-07', '09:00:00', 'Realizada', 260.0, 'Presencial', 'Consulta clínica 1'),
(2, 2, 5, 5, '2026-03-13', '10:00:00', 'Realizada', 172.8, 'Presencial', 'Consulta clínica 2'),
(3, 3, 6, 6, '2026-03-19', '11:00:00', 'Realizada', 208.0, 'Presencial', 'Consulta clínica 3'),
(4, 4, 7, 7, '2026-03-25', '12:00:00', 'Realizada', 250.0, 'Presencial', 'Consulta clínica 4'),
(5, 5, 8, 8, '2026-03-31', '13:00:00', 'Cancelada', 165.6, 'Presencial', 'Consulta clínica 5'),
(6, 6, 9, 9, '2026-04-06', '14:00:00', 'Faltou', 195.0, 'Presencial', 'Consulta clínica 6'),
(7, 7, 10, 10, '2026-04-12', '15:00:00', 'Realizada', 180.0, 'Presencial', 'Consulta clínica 7'),
(8, 8, 11, 11, '2026-04-18', '08:00:00', 'Realizada', 194.4, 'Presencial', 'Consulta clínica 8'),
(9, 9, 12, 12, '2026-04-24', '09:00:00', 'Agendada', 169.0, 'Presencial', 'Consulta clínica 9'),
(10, 10, 13, 13, '2026-04-30', '10:00:00', 'Realizada', 290.0, 'Presencial', 'Consulta clínica 10'),
(11, 11, 14, 14, '2026-05-06', '11:00:00', 'Faltou', 194.4, 'Presencial', 'Consulta clínica 11'),
(12, 12, 15, 15, '2026-05-12', '12:00:00', 'Realizada', 136.5, 'Presencial', 'Consulta clínica 12'),
(13, 13, 1, 1, '2026-05-18', '13:00:00', 'Realizada', 280.0, 'Presencial', 'Consulta clínica 13'),
(14, 14, 2, 2, '2026-05-24', '14:00:00', 'Cancelada', 158.4, 'Presencial', 'Consulta clínica 14'),
(15, 15, 3, 3, '2026-05-30', '15:00:00', 'Realizada', 130.0, 'Presencial', 'Consulta clínica 15'),
(16, 1, 4, 4, '2026-06-05', '08:00:00', 'Realizada', 260.0, 'Presencial', 'Consulta clínica 16'),
(17, 2, 5, 5, '2026-06-11', '09:00:00', 'Realizada', 172.8, 'Presencial', 'Consulta clínica 17'),
(18, 3, 6, 6, '2026-06-17', '10:00:00', 'Faltou', 208.0, 'Presencial', 'Consulta clínica 18'),
(19, 4, 7, 7, '2026-06-23', '11:00:00', 'Realizada', 250.0, 'Presencial', 'Consulta clínica 19'),
(20, 5, 8, 8, '2026-06-29', '12:00:00', 'Agendada', 165.6, 'Presencial', 'Consulta clínica 20');
INSERT INTO prontuarios (id_prontuario, id_consulta, id_paciente, id_medico, data_registro, anotacoes, diagnostico, conduta, alergias, observacao) VALUES
(1, 1, 1, 4, '2026-03-14', 'Paciente avaliado na consulta 1.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 1'),
(2, 2, 2, 5, '2026-03-20', 'Paciente avaliado na consulta 2.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 2'),
(3, 3, 3, 6, '2026-03-26', 'Paciente avaliado na consulta 3.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 3'),
(4, 4, 4, 7, '2026-04-01', 'Paciente avaliado na consulta 4.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 4'),
(5, 5, 5, 8, '2026-04-07', 'Paciente avaliado na consulta 5.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 5'),
(6, 6, 6, 9, '2026-04-13', 'Paciente avaliado na consulta 6.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 6'),
(7, 7, 7, 10, '2026-04-19', 'Paciente avaliado na consulta 7.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 7'),
(8, 8, 8, 11, '2026-04-25', 'Paciente avaliado na consulta 8.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 8'),
(9, 9, 9, 12, '2026-05-01', 'Paciente avaliado na consulta 9.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 9'),
(10, 10, 10, 13, '2026-05-07', 'Paciente avaliado na consulta 10.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 10'),
(11, 11, 11, 14, '2026-05-13', 'Paciente avaliado na consulta 11.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 11'),
(12, 12, 12, 15, '2026-05-19', 'Paciente avaliado na consulta 12.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 12'),
(13, 13, 13, 1, '2026-05-25', 'Paciente avaliado na consulta 13.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 13'),
(14, 14, 14, 2, '2026-05-31', 'Paciente avaliado na consulta 14.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 14'),
(15, 15, 15, 3, '2026-06-06', 'Paciente avaliado na consulta 15.', 'Quadro clínico estável', 'Manter acompanhamento', 'Sem alergias relatadas', 'Registro clínico 15');
INSERT INTO prescricoes (id_prescricao, id_prontuario, id_paciente, id_medico, medicamento, dosagem, frequencia, duracao, data_prescricao, orientacoes) VALUES
(1, 1, 1, 4, 'Medicamento 1', '10 mg', '1 vez ao dia', '6 dias', '2026-03-14', 'Usar conforme orientação médica'),
(2, 2, 2, 5, 'Medicamento 2', '15 mg', '1 vez ao dia', '7 dias', '2026-03-20', 'Usar conforme orientação médica'),
(3, 3, 3, 6, 'Medicamento 3', '20 mg', '1 vez ao dia', '8 dias', '2026-03-26', 'Usar conforme orientação médica'),
(4, 4, 4, 7, 'Medicamento 4', '5 mg', '1 vez ao dia', '9 dias', '2026-04-01', 'Usar conforme orientação médica'),
(5, 5, 5, 8, 'Medicamento 5', '10 mg', '1 vez ao dia', '10 dias', '2026-04-07', 'Usar conforme orientação médica'),
(6, 6, 6, 9, 'Medicamento 6', '15 mg', '1 vez ao dia', '11 dias', '2026-04-13', 'Usar conforme orientação médica'),
(7, 7, 7, 10, 'Medicamento 7', '20 mg', '1 vez ao dia', '12 dias', '2026-04-19', 'Usar conforme orientação médica'),
(8, 8, 8, 11, 'Medicamento 8', '5 mg', '1 vez ao dia', '13 dias', '2026-04-25', 'Usar conforme orientação médica'),
(9, 9, 9, 12, 'Medicamento 9', '10 mg', '1 vez ao dia', '14 dias', '2026-05-01', 'Usar conforme orientação médica'),
(10, 10, 10, 13, 'Medicamento 10', '15 mg', '1 vez ao dia', '5 dias', '2026-05-07', 'Usar conforme orientação médica'),
(11, 11, 11, 14, 'Medicamento 11', '20 mg', '1 vez ao dia', '6 dias', '2026-05-13', 'Usar conforme orientação médica'),
(12, 12, 12, 15, 'Medicamento 12', '5 mg', '1 vez ao dia', '7 dias', '2026-05-19', 'Usar conforme orientação médica'),
(13, 13, 13, 1, 'Medicamento 13', '10 mg', '1 vez ao dia', '8 dias', '2026-05-25', 'Usar conforme orientação médica'),
(14, 14, 14, 2, 'Medicamento 14', '15 mg', '1 vez ao dia', '9 dias', '2026-05-31', 'Usar conforme orientação médica'),
(15, 15, 15, 3, 'Medicamento 15', '20 mg', '1 vez ao dia', '10 dias', '2026-06-06', 'Usar conforme orientação médica');
INSERT INTO pagamentos (id_pagamento, id_consulta, id_paciente, valor, data_vencimento, data_pagamento, metodo, status_pagamento, dias_atraso, observacao) VALUES
(1, 1, 1, 260.0, '2026-03-12', '2026-03-12', 'Pix', 'Pago', 0, 'Pagamento da consulta 1'),
(2, 2, 2, 172.8, '2026-03-18', '2026-03-21', 'Cartão', 'Pago', 3, 'Pagamento da consulta 2'),
(3, 3, 3, 208.0, '2026-03-24', NULL, 'Pix', 'Pendente', 18, 'Pagamento da consulta 3'),
(4, 4, 4, 250.0, '2026-03-30', '2026-03-31', 'Dinheiro', 'Pago', 1, 'Pagamento da consulta 4'),
(5, 5, 5, 165.6, '2026-04-05', '2026-04-12', 'Cartão', 'Pago', 7, 'Pagamento da consulta 5'),
(6, 6, 6, 195.0, '2026-04-11', NULL, 'Pix', 'Pendente', 35, 'Pagamento da consulta 6'),
(7, 7, 7, 180.0, '2026-04-17', '2026-04-17', 'Pix', 'Pago', 0, 'Pagamento da consulta 7'),
(8, 8, 8, 194.4, '2026-04-23', '2026-05-05', 'Cartão', 'Pago', 12, 'Pagamento da consulta 8'),
(9, 9, 9, 169.0, '2026-04-29', NULL, 'Dinheiro', 'Cancelado', 0, 'Pagamento da consulta 9'),
(10, 10, 10, 290.0, '2026-05-05', '2026-05-07', 'Pix', 'Pago', 2, 'Pagamento da consulta 10'),
(11, 11, 11, 194.4, '2026-05-11', NULL, 'Cartão', 'Pendente', 28, 'Pagamento da consulta 11'),
(12, 12, 12, 136.5, '2026-05-17', '2026-05-22', 'Pix', 'Pago', 5, 'Pagamento da consulta 12'),
(13, 13, 13, 280.0, '2026-05-23', '2026-05-23', 'Dinheiro', 'Pago', 0, 'Pagamento da consulta 13'),
(14, 14, 14, 158.4, '2026-05-29', NULL, 'Cartão', 'Pendente', 22, 'Pagamento da consulta 14'),
(15, 15, 15, 130.0, '2026-06-04', '2026-06-08', 'Pix', 'Pago', 4, 'Pagamento da consulta 15'),
(16, 16, 1, 260.0, '2026-06-10', '2026-06-10', 'Pix', 'Pago', 0, 'Pagamento da consulta 16'),
(17, 17, 2, 172.8, '2026-06-16', '2026-06-25', 'Cartão', 'Pago', 9, 'Pagamento da consulta 17'),
(18, 18, 3, 208.0, '2026-06-22', NULL, 'Pix', 'Pendente', 40, 'Pagamento da consulta 18'),
(19, 19, 4, 250.0, '2026-06-28', '2026-06-29', 'Dinheiro', 'Pago', 1, 'Pagamento da consulta 19'),
(20, 20, 5, 165.6, '2026-07-04', NULL, 'Cartão', 'Pendente', 31, 'Pagamento da consulta 20');

-- 3. UPDATE - três operações relevantes
UPDATE consultas SET status_consulta='Realizada' WHERE id_consulta=9;
UPDATE pagamentos SET status_pagamento='Pago', data_pagamento='2026-06-25', dias_atraso=10 WHERE id_pagamento=11;
UPDATE pacientes SET telefone='8399999099' WHERE id_paciente=5;

-- 4. DQL - consultas de agregação/agrupamento
-- Q1: quantidade de pacientes por plano
SELECT tipo_plano, COUNT(*) AS quantidade_pacientes FROM pacientes GROUP BY tipo_plano ORDER BY quantidade_pacientes DESC;

-- Q2: faturamento pago por especialidade
SELECT e.nome AS especialidade, ROUND(SUM(pag.valor),2) AS faturamento_pago
FROM pagamentos pag JOIN consultas c ON pag.id_consulta=c.id_consulta JOIN especialidades e ON c.id_especialidade=e.id_especialidade
WHERE pag.status_pagamento='Pago' GROUP BY e.nome ORDER BY faturamento_pago DESC;

-- Q3: média, maior e menor valor das consultas por plano
SELECT p.tipo_plano, ROUND(AVG(c.valor_consulta),2) AS media_valor, MAX(c.valor_consulta) AS maior_valor, MIN(c.valor_consulta) AS menor_valor
FROM consultas c JOIN pacientes p ON c.id_paciente=p.id_paciente GROUP BY p.tipo_plano;

-- Q4: média de atraso e número de pagamentos em atraso por plano
SELECT p.tipo_plano, ROUND(AVG(pg.dias_atraso),2) AS atraso_medio_dias, SUM(CASE WHEN pg.dias_atraso>0 THEN 1 ELSE 0 END) AS pagamentos_com_atraso
FROM pagamentos pg JOIN pacientes p ON pg.id_paciente=p.id_paciente GROUP BY p.tipo_plano ORDER BY atraso_medio_dias DESC;

-- 5. DQL - JOINs
-- J1 INNER JOIN: consultas com paciente, médico e especialidade
SELECT c.id_consulta, p.nome_completo AS paciente, m.nome_completo AS medico, e.nome AS especialidade, c.data_consulta, c.status_consulta
FROM consultas c INNER JOIN pacientes p ON c.id_paciente=p.id_paciente INNER JOIN medicos m ON c.id_medico=m.id_medico INNER JOIN especialidades e ON c.id_especialidade=e.id_especialidade;

-- J2 LEFT JOIN: todos os pacientes e seus pagamentos, inclusive quem não tiver pagamento
SELECT p.nome_completo, p.tipo_plano, pg.status_pagamento, pg.valor, pg.dias_atraso
FROM pacientes p LEFT JOIN pagamentos pg ON p.id_paciente=pg.id_paciente ORDER BY p.nome_completo;

-- J3 RIGHT JOIN: especialidades e médicos vinculados
SELECT e.nome AS especialidade, m.nome_completo AS medico, me.tipo_vinculo
FROM medicos m RIGHT JOIN medico_especialidade me ON m.id_medico=me.id_medico RIGHT JOIN especialidades e ON me.id_especialidade=e.id_especialidade;

-- J4 INNER JOIN: prescrições com paciente e médico
SELECT pr.id_prescricao, p.nome_completo AS paciente, m.nome_completo AS medico, pr.medicamento, pr.dosagem, pr.data_prescricao
FROM prescricoes pr INNER JOIN pacientes p ON pr.id_paciente=p.id_paciente INNER JOIN medicos m ON pr.id_medico=m.id_medico;

-- Consulta extra diretamente ligada ao Tema 2: inadimplência
SELECT p.nome_completo, p.tipo_plano, COUNT(pg.id_pagamento) AS qtd_pagamentos,
 ROUND(AVG(pg.dias_atraso),2) AS atraso_medio,
 SUM(CASE WHEN pg.dias_atraso>0 OR pg.status_pagamento='Pendente' THEN 1 ELSE 0 END) AS ocorrencias_atraso
FROM pacientes p LEFT JOIN pagamentos pg ON p.id_paciente=pg.id_paciente
GROUP BY p.id_paciente, p.nome_completo, p.tipo_plano ORDER BY atraso_medio DESC;
