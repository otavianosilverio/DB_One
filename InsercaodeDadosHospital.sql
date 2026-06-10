-- Script de inserção de dados de teste (Seed Data)
BEGIN;

-- 1. Inserindo Especialidades
INSERT INTO public.especialidade (nome) VALUES
('Cardiologia'),
('Pediatria'),
('Ortopedia'),
('Clínica Médica'),
('Neurologia');

-- 2. Inserindo Hospitais
INSERT INTO public.hospital (nome, endereco) VALUES
('Hospital Central de Belo Horizonte', 'Av. Afonso Pena, 1000 - Centro'),
('Hospital Santa Lúcia', 'Rua Bahia, 450 - Lourdes'),
('UAI Sete Lagoas', 'Av. Raquel Teixeira Viana, 500 - Canaã');

-- 3. Inserindo Médicos 
-- Nota: Como o ID é SERIAL, assumimos os IDs gerados de 1 a 5 para especialidades e 1 a 3 para hospitais.
INSERT INTO public.medico (nome, email, ativo, especialidade_id, hospital_id) VALUES
('Dr. Arnaldo Silva', 'arnaldo.silva@email.com', true, 1, 1), -- Cardiologia, Hosp. Central
('Dra. Beatriz Santos', 'beatriz.santos@email.com', true, 2, 1), -- Pediatria, Hosp. Central
('Dr. Carlos Oliveira', 'carlos.oliveira@email.com', true, 3, 2), -- Ortopedia, Hosp. Santa Lúcia
('Dra. Daniela Prates', 'daniela.prates@email.com', true, 4, 3), -- Clínica Médica, UAI Sete Lagoas
('Dr. Eduardo Costa', 'eduardo.costa@email.com', false, 5, 2); -- Neurologia (Inativo), Hosp. Santa Lúcia

-- 4. Inserindo Pacientes
-- Altura e Peso utilizam o formato numeric(4,2) e numeric(5,2) respetivamente.
INSERT INTO public.paciente (nome, sexo, telefone, data_nascimento, endereco, altura, peso) VALUES
('Mariana Souza', 'F', '(31) 98888-1111', '1990-05-15', 'Rua dos Tupis, 120 - Centro', 1.65, 62.50),
('João Pedro Silva', 'M', '(31) 98765-2222', '1985-10-22', 'Av. Amazonas, 3000 - Barro Preto', 1.80, 85.00),
('Ana Clara Lima', 'F', '(31) 99111-3333', '2015-03-08', 'Rua Sergipe, 88 - Savassi', 1.25, 28.40),
('Roberto Fonseca', 'M', NULL, '1972-12-30', NULL, 1.74, 79.10); -- Testando campos nulos (telefone e endereço)

-- 5. Inserindo Consultas
-- A chave primária composta é (paciente_id, medico_id, data_hora)
INSERT INTO public.consulta (paciente_id, medico_id, data_hora) VALUES
(1, 1, '2026-06-01 14:00:00'), -- Mariana com Dr. Arnaldo
(1, 3, '2026-06-15 09:30:00'), -- Mariana com Dr. Carlos
(2, 4, '2026-06-01 15:15:00'), -- João Pedro com Dra. Daniela
(3, 2, '2026-06-02 10:00:00'), -- Ana Clara com Dra. Beatriz (Pediatra)
(4, 1, '2026-06-03 16:00:00'); -- Roberto com Dr. Arnaldo

COMMIT;