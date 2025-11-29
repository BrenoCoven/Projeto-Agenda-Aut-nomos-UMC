-- =====================================================
-- SCRIPT DE CRIAÇÃO DO BANCO DE DADOS
-- Sistema de Agendamento de Serviços Autônomos
-- =====================================================

-- Cria o banco de dados
CREATE DATABASE IF NOT EXISTS agenda_autonomo_db 
DEFAULT CHARACTER SET utf8mb4 
DEFAULT COLLATE utf8mb4_unicode_ci;

-- Seleciona o banco de dados
USE agenda_autonomo_db;

-- =====================================================
-- TABELA: Usuario
-- =====================================================
CREATE TABLE IF NOT EXISTS Usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    tipo ENUM('ADM', 'AUTONOMO', 'CLIENTE') NOT NULL,
    endereco VARCHAR(255),
    foto_base64 LONGTEXT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_tipo (tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABELA: Servico
-- =====================================================
CREATE TABLE IF NOT EXISTS Servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_fim TIME NOT NULL,
    duracao_minutos INT NOT NULL,
    autonomo_id INT NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (autonomo_id) REFERENCES Usuario(id) ON DELETE CASCADE,
    INDEX idx_autonomo (autonomo_id),
    INDEX idx_categoria (categoria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABELA: Agendamento
-- =====================================================
CREATE TABLE IF NOT EXISTS Agendamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    servico_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    status ENUM('PENDENTE', 'CONFIRMADO', 'CANCELADO') DEFAULT 'PENDENTE',
    data_solicitacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cliente_id) REFERENCES Usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (servico_id) REFERENCES Servico(id) ON DELETE CASCADE,
    INDEX idx_cliente (cliente_id),
    INDEX idx_servico (servico_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABELA: Avaliacao
-- =====================================================
CREATE TABLE IF NOT EXISTS Avaliacao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    agendamento_id INT NOT NULL,
    cliente_id INT NOT NULL,
    servico_id INT NOT NULL,
    nota INT NOT NULL CHECK (nota >= 1 AND nota <= 5),
    comentario TEXT,
    data_avaliacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (agendamento_id) REFERENCES Agendamento(id) ON DELETE CASCADE,
    FOREIGN KEY (cliente_id) REFERENCES Usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (servico_id) REFERENCES Servico(id) ON DELETE CASCADE,
    UNIQUE KEY unique_agendamento_avaliacao (agendamento_id),
    INDEX idx_cliente (cliente_id),
    INDEX idx_servico (servico_id),
    INDEX idx_nota (nota)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- DADOS DE EXEMPLO (SEED)
-- =====================================================

-- Inserir usuário Administrador
INSERT INTO Usuario (nome, email, senha, tipo, endereco) 
VALUES ('Administrador', 'admin@sistema.com', 'admin123', 'ADM', 'Sistema');

-- Inserir alguns Autônomos de exemplo
INSERT INTO Usuario (nome, email, senha, tipo, endereco) 
VALUES 
    ('João Silva', 'joao@email.com', '123456', 'AUTONOMO', 'Rua A, 123 - Centro'),
    ('Maria Santos', 'maria@email.com', '123456', 'AUTONOMO', 'Av. B, 456 - Jardins'),
    ('Pedro Costa', 'pedro@email.com', '123456', 'AUTONOMO', 'Rua C, 789 - Vila Nova'),
    ('Ana Beatriz', 'ana.beatriz@email.com', '123456', 'AUTONOMO', 'Rua das Flores, 456 - Centro'),
    ('Carlos Mendes', 'carlos.mendes@email.com', '123456', 'AUTONOMO', 'Av. Paulista, 1000 - Bela Vista');

-- Inserir alguns Clientes de exemplo
INSERT INTO Usuario (nome, email, senha, tipo, endereco) 
VALUES 
    ('Ana Paula', 'ana@email.com', '123456', 'CLIENTE', 'Rua D, 321 - Centro'),
    ('Carlos Eduardo', 'carlos@email.com', '123456', 'CLIENTE', 'Av. E, 654 - Bairro Alto'),
    ('Mariana Costa', 'mariana@email.com', '123456', 'CLIENTE', 'Rua F, 789 - Vila Nova');

-- Inserir Serviços de exemplo (Beleza e Estética)
INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) 
VALUES 
    ('Corte de Cabelo Masculino', 'Corte moderno e profissional com acabamento perfeito', 35.00, 'Beleza e Estética', '08:00:00', '18:00:00', 30, 2),
    ('Manicure e Pedicure', 'Serviço completo de cuidado com unhas das mãos e pés', 45.00, 'Beleza e Estética', '09:00:00', '17:00:00', 60, 4),
    ('Depilação Completa', 'Depilação com cera quente em todo o corpo', 80.00, 'Beleza e Estética', '09:00:00', '18:00:00', 90, 4),
    ('Corte e Escova', 'Corte de cabelo feminino com escova profissional', 55.00, 'Beleza e Estética', '08:00:00', '18:00:00', 45, 4),
    ('Maquiagem para Eventos', 'Maquiagem profissional para festas e eventos especiais', 120.00, 'Beleza e Estética', '08:00:00', '20:00:00', 60, 4),
    ('Design de Sobrancelhas', 'Design e henna para sobrancelhas perfeitas', 40.00, 'Beleza e Estética', '09:00:00', '17:00:00', 30, 4),
    ('Tratamento Facial', 'Limpeza de pele profunda e hidratação facial', 90.00, 'Beleza e Estética', '09:00:00', '18:00:00', 60, 4),
    ('Massagem Relaxante', 'Massagem terapêutica para relaxamento completo', 100.00, 'Beleza e Estética', '08:00:00', '19:00:00', 60, 4);

-- Inserir Serviços de exemplo (Reformas e Reparos)
INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) 
VALUES 
    ('Pintura Residencial', 'Pintura interna e externa com materiais de qualidade', 150.00, 'Reformas e Reparos', '07:00:00', '18:00:00', 240, 5),
    ('Instalação Elétrica', 'Instalação e manutenção elétrica residencial', 200.00, 'Reformas e Reparos', '08:00:00', '17:00:00', 180, 5),
    ('Encanamento', 'Reparos e instalações hidráulicas', 180.00, 'Reformas e Reparos', '08:00:00', '18:00:00', 120, 5),
    ('Carpintaria', 'Móveis sob medida e reparos em madeira', 250.00, 'Reformas e Reparos', '08:00:00', '17:00:00', 300, 5),
    ('Azulejista', 'Instalação de azulejos e revestimentos', 120.00, 'Reformas e Reparos', '07:00:00', '18:00:00', 180, 5),
    ('Marceneiro', 'Fabricação de móveis planejados', 300.00, 'Reformas e Reparos', '08:00:00', '17:00:00', 360, 5),
    ('Soldador', 'Serviços de solda e estruturas metálicas', 220.00, 'Reformas e Reparos', '08:00:00', '17:00:00', 120, 5),
    ('Jardineiro', 'Manutenção de jardins e paisagismo', 80.00, 'Reformas e Reparos', '07:00:00', '18:00:00', 120, 5);

-- Inserir Serviços de exemplo (Educação)
INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) 
VALUES 
    ('Aula de Violão', 'Aula particular de violão para iniciantes e intermediários', 60.00, 'Educação', '08:00:00', '20:00:00', 60, 2),
    ('Aula de Inglês', 'Aulas de inglês conversação e gramática', 80.00, 'Educação', '08:00:00', '20:00:00', 60, 2),
    ('Aula de Matemática', 'Reforço escolar de matemática para ensino médio', 70.00, 'Educação', '08:00:00', '20:00:00', 60, 3),
    ('Aula de Piano', 'Aulas de piano clássico e popular', 90.00, 'Educação', '08:00:00', '20:00:00', 60, 2),
    ('Aula de Informática', 'Aulas de informática básica e avançada', 65.00, 'Educação', '08:00:00', '20:00:00', 60, 4),
    ('Preparatório ENEM', 'Aulas preparatórias para o ENEM', 100.00, 'Educação', '08:00:00', '20:00:00', 90, 3),
    ('Aula de Espanhol', 'Aulas particulares de espanhol', 75.00, 'Educação', '08:00:00', '20:00:00', 60, 4),
    ('Aula de Canto', 'Técnicas vocais e preparação para apresentações', 85.00, 'Educação', '08:00:00', '20:00:00', 60, 2);

-- Inserir Serviços de exemplo (Tecnologia)
INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) 
VALUES 
    ('Consultoria de TI', 'Suporte e consultoria em tecnologia da informação', 100.00, 'Tecnologia', '08:00:00', '18:00:00', 60, 5),
    ('Desenvolvimento de Sites', 'Criação de sites responsivos e modernos', 500.00, 'Tecnologia', '08:00:00', '18:00:00', 480, 5),
    ('Manutenção de Computadores', 'Formatação, limpeza e reparos em PCs', 80.00, 'Tecnologia', '08:00:00', '18:00:00', 120, 5),
    ('Configuração de Redes', 'Instalação e configuração de redes domésticas', 150.00, 'Tecnologia', '08:00:00', '18:00:00', 120, 5),
    ('Suporte Técnico Remoto', 'Suporte técnico via acesso remoto', 60.00, 'Tecnologia', '08:00:00', '20:00:00', 60, 5),
    ('Desenvolvimento de Apps', 'Criação de aplicativos mobile', 800.00, 'Tecnologia', '08:00:00', '18:00:00', 480, 5),
    ('Backup e Recuperação', 'Serviços de backup e recuperação de dados', 120.00, 'Tecnologia', '08:00:00', '18:00:00', 90, 5),
    ('Segurança Digital', 'Instalação de antivírus e proteção digital', 90.00, 'Tecnologia', '08:00:00', '18:00:00', 60, 5);

-- Inserir Serviços de exemplo (Saúde)
INSERT INTO Servico (titulo, descricao, preco, categoria, horario_inicio, horario_fim, duracao_minutos, autonomo_id) 
VALUES 
    ('Personal Trainer', 'Treino personalizado e acompanhamento nutricional', 80.00, 'Saúde', '06:00:00', '20:00:00', 60, 3),
    ('Fisioterapia', 'Sessões de fisioterapia e reabilitação', 100.00, 'Saúde', '08:00:00', '18:00:00', 60, 3),
    ('Nutricionista', 'Consultoria nutricional e planos alimentares', 120.00, 'Saúde', '08:00:00', '18:00:00', 60, 4),
    ('Yoga e Pilates', 'Aulas de yoga e pilates em grupo ou individual', 70.00, 'Saúde', '06:00:00', '20:00:00', 60, 3),
    ('Massagem Terapêutica', 'Massagem para alívio de dores e tensões', 90.00, 'Saúde', '08:00:00', '18:00:00', 60, 3),
    ('Acompanhamento Nutricional', 'Acompanhamento mensal de dieta e nutrição', 150.00, 'Saúde', '08:00:00', '18:00:00', 60, 4),
    ('Aulas de Dança', 'Aulas de dança de salão e ritmos diversos', 60.00, 'Saúde', '08:00:00', '20:00:00', 60, 3),
    ('Psicologia', 'Sessões de terapia e acompanhamento psicológico', 130.00, 'Saúde', '08:00:00', '18:00:00', 60, 4);

-- Inserir Agendamentos de exemplo para todos os usuários
-- Clientes: 5, 6, 7 (IDs após admin + 5 autônomos)
-- Autônomos: 2, 3, 4, 5, 6 (IDs 2-6)
-- Serviços: 1-32

INSERT INTO Agendamento (cliente_id, servico_id, data_hora, status) 
VALUES 
    -- Cliente 5 (Ana Paula) - agendamentos variados
    (5, 4, '2025-12-01 09:00:00', 'CONFIRMADO'),   -- Corte e Escova
    (5, 2, '2025-12-02 14:00:00', 'PENDENTE'),     -- Manicure e Pedicure
    (5, 18, '2025-12-03 10:00:00', 'CONFIRMADO'),  -- Aula de Inglês
    (5, 27, '2025-12-04 15:00:00', 'PENDENTE'),    -- Manutenção de Computadores
    
    -- Cliente 6 (Carlos Eduardo) - agendamentos variados
    (6, 1, '2025-12-01 11:00:00', 'CONFIRMADO'),   -- Corte de Cabelo Masculino
    (6, 3, '2025-12-02 16:00:00', 'PENDENTE'),     -- Depilação Completa
    (6, 19, '2025-12-03 09:00:00', 'CONFIRMADO'),  -- Aula de Matemática
    (6, 26, '2025-12-04 13:00:00', 'PENDENTE'),    -- Desenvolvimento de Sites
    
    -- Cliente 7 (Mariana Costa) - agendamentos variados
    (7, 4, '2025-12-01 10:00:00', 'CONFIRMADO'),   -- Corte e Escova
    (7, 5, '2025-12-02 14:30:00', 'PENDENTE'),     -- Maquiagem para Eventos
    (7, 23, '2025-12-03 11:00:00', 'CONFIRMADO'),  -- Aula de Espanhol
    (7, 31, '2025-12-04 16:00:00', 'PENDENTE'),    -- Backup e Recuperação
    
    -- Cliente 8 (Bruno Santos) - agendamentos variados
    (8, 7, '2025-12-01 15:00:00', 'CONFIRMADO'),   -- Tratamento Facial
    (8, 6, '2025-12-02 09:00:00', 'PENDENTE'),     -- Design de Sobrancelhas
    (8, 17, '2025-12-03 14:00:00', 'CONFIRMADO'),  -- Aula de Violão
    (8, 9, '2025-12-04 10:00:00', 'PENDENTE'),     -- Pintura Residencial
    
    -- Cliente 9 (Camila Rodrigues) - agendamentos variados
    (9, 7, '2025-12-01 13:00:00', 'CONFIRMADO'),   -- Tratamento Facial
    (9, 20, '2025-12-02 10:00:00', 'PENDENTE'),    -- Aula de Piano
    (9, 24, '2025-12-03 15:00:00', 'CONFIRMADO'),  -- Aula de Canto
    (9, 34, '2025-12-04 11:00:00', 'PENDENTE'),    -- Fisioterapia
    
    -- Mais agendamentos para diferentes dias e horários
    (5, 10, '2025-12-05 08:00:00', 'PENDENTE'),    -- Instalação Elétrica
    (6, 11, '2025-12-05 09:00:00', 'CONFIRMADO'),  -- Encanamento
    (7, 35, '2025-12-05 10:00:00', 'PENDENTE'),    -- Nutricionista
    (8, 40, '2025-12-05 11:00:00', 'CONFIRMADO'),  -- Psicologia
    (9, 22, '2025-12-05 14:00:00', 'PENDENTE'),    -- Preparatório ENEM
    
    -- Agendamentos para a próxima semana
    (5, 29, '2025-12-08 09:00:00', 'PENDENTE'),    -- Suporte Técnico Remoto
    (6, 13, '2025-12-08 10:00:00', 'CONFIRMADO'),  -- Azulejista
    (7, 36, '2025-12-08 11:00:00', 'PENDENTE'),    -- Yoga e Pilates
    (8, 17, '2025-12-08 14:00:00', 'CONFIRMADO'),  -- Aula de Violão
    (9, 16, '2025-12-08 15:00:00', 'PENDENTE'),    -- Jardineiro
    
    -- Agendamentos cancelados (para mostrar histórico)
    (5, 32, '2025-11-25 10:00:00', 'CANCELADO'),  -- Segurança Digital
    (6, 37, '2025-11-26 14:00:00', 'CANCELADO'),  -- Massagem Terapêutica
    (7, 6, '2025-11-27 09:00:00', 'CANCELADO');    -- Design de Sobrancelhas

-- =====================================================
-- AVALIAÇÕES DE EXEMPLO
-- Média de estrelas: 4.0
-- =====================================================

-- Inserir avaliações para agendamentos confirmados que já terminaram
INSERT INTO Avaliacao (agendamento_id, cliente_id, servico_id, nota, comentario, data_avaliacao) 
VALUES 
    -- Avaliações com nota 4
    (1, 5, 4, 4, 'Excelente serviço! A profissional foi muito atenciosa e o resultado ficou perfeito. Recomendo!', '2025-12-01 10:30:00'),
    (3, 5, 18, 4, 'Aula muito boa, professor paciente e didático. Aprendi bastante!', '2025-12-03 11:00:00'),
    (5, 6, 1, 4, 'Corte moderno e bem feito. O barbeiro é muito profissional e atencioso.', '2025-12-01 11:30:00'),
    (7, 6, 19, 4, 'Aula excelente! Consegui entender os conceitos que tinha dificuldade. Muito recomendado!', '2025-12-03 10:00:00'),
    (9, 7, 4, 4, 'Adorei o resultado! Profissional muito competente e simpática.', '2025-12-01 10:45:00'),
    (11, 7, 23, 4, 'Aula de espanhol muito produtiva. Professor dedicado e com boa metodologia.', '2025-12-03 12:00:00'),
    (13, 8, 7, 4, 'Tratamento facial incrível! Minha pele ficou muito mais suave e hidratada.', '2025-12-01 16:00:00'),
    (15, 8, 17, 4, 'Aula de violão muito boa! Professor paciente e com ótima didática.', '2025-12-03 15:00:00'),
    (17, 9, 7, 4, 'Tratamento facial excelente! Profissional muito competente.', '2025-12-01 14:00:00'),
    (19, 9, 24, 4, 'Aula de canto maravilhosa! Aprendi técnicas importantes para melhorar minha voz.', '2025-12-03 16:00:00'),
    
    -- Mais algumas avaliações com nota 4 para garantir média 4
    (10, 6, 11, 4, 'Serviço de encanamento muito bem feito! Resolveu o problema rapidamente.', '2025-12-05 10:00:00'),
    (12, 8, 40, 4, 'Sessão de psicologia muito proveitosa. Profissional muito empático e competente.', '2025-12-05 12:00:00'),
    (16, 6, 13, 4, 'Trabalho de azulejista impecável! Ficou exatamente como eu queria.', '2025-12-08 11:00:00'),
    (18, 8, 17, 4, 'Segunda aula de violão, continuo muito satisfeita com o professor!', '2025-12-08 15:00:00');

-- =====================================================
-- CONSULTAS ÚTEIS PARA TESTE
-- =====================================================

-- Ver todos os usuários
-- SELECT * FROM Usuario;

-- Ver todos os serviços com nome do autônomo
-- SELECT s.*, u.nome AS autonomo_nome 
-- FROM Servico s 
-- JOIN Usuario u ON s.autonomo_id = u.id;

-- Ver todos os agendamentos com detalhes
-- SELECT a.*, 
--        c.nome AS cliente_nome, 
--        s.titulo AS servico_titulo, 
--        au.nome AS autonomo_nome
-- FROM Agendamento a
-- JOIN Usuario c ON a.cliente_id = c.id
-- JOIN Servico s ON a.servico_id = s.id
-- JOIN Usuario au ON s.autonomo_id = au.id;

