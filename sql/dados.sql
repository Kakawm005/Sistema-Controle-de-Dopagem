-- Dados fictícios para carregar em um banco recém-criado.
SET NAMES utf8mb4;
USE db_SistemaControleDopagem;

START TRANSACTION;

INSERT INTO atleta (id_atleta, nome, sobrenome, data_nascimento, nacionalidade, sexo, email, telefone) VALUES
    (1, 'Ana', 'Demo', '2000-01-01', 'Brasil', 'F', 'ana.demo@example.com', '+550000000001'),
    (2, 'Caio', 'Demo', '1999-07-01', 'Brasil', 'M', 'caio.demo@example.com', '+550000000002');

INSERT INTO documento (numero, tipo, id_atleta_fk) VALUES ('DEMO-DOC-01', 'Outro', 1);
INSERT INTO endereco (cep, numero, complemento, id_atleta_fk) VALUES ('00000-000', '0', 'Endereço fictício', 1);

INSERT INTO esporte (id_esporte, nome, disciplina) VALUES
    (1, 'Atletismo', 'Corrida'),
    (2, 'Natação', 'Estilo livre');

INSERT INTO atleta_esporte (id_atleta_fk, id_esporte_fk) VALUES (1, 1), (2, 2);

INSERT INTO laboratorio (id_laboratorio, nome, localizacao, contato) VALUES
    (1, 'Laboratório Demo', 'Cidade fictícia', '+550000000003');

INSERT INTO teste (id_teste, status, CodOrdTeste, data_teste, id_atleta_fk, id_esporte_fk, id_laboratorio_fk) VALUES
    (1, 'Aprovado', 'DEMO-001', '2025-01-10 09:00:00', 1, 1, 1),
    (2, 'Pendente', 'DEMO-002', '2025-01-11 10:00:00', 2, 2, 1);

INSERT INTO resultado_teste (resultado, observacoes, data_resultado, id_teste_fk) VALUES
    ('Negativo', 'Resultado de demonstração', '2025-01-10 15:00:00', 1);

INSERT INTO autoridade (tipo, nome, id_teste_fk) VALUES ('Coletor de Amostra', 'Pessoa Demo', 1);
INSERT INTO oficial (nome, sobrenome, email, telefone) VALUES
    ('Oficial', 'Demo', 'oficial.demo@example.com', '+550000000004');

INSERT INTO equipamento (id_equipamento, fabricante, modelo) VALUES (1, 'Fabricante Demo', 'Modelo 01');

INSERT INTO amostra (id_amostra, num_amostra_parcial, data_hora_selagem, cod_amostra_parcial, inicial_atleta, id_atleta_fk, id_equipamento_fk) VALUES
    (1, 'AM-001', '2025-01-10 09:15:00', 'SELO-001', 'AD', 1, 1);

INSERT INTO tipo_amostra (nome, volume, densidade, id_amostra_fk) VALUES ('Urina', 10.00, 1.00, 1);

COMMIT;
