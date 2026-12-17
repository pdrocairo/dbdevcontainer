-- Sinapse | Atividade 3 | Script DML (PostgreSQL)
-- Executar depois do comandos_ddl.sql, em banco vazio (os IDs são gerados de 1 a 5).

-- Comando B1. Inserir 5 registros em cada tabela.
INSERT INTO perfil (tipo_perfil, orcamento_min, orcamento_max) VALUES
    ('jogos',             3500.00,  6000.00),
    ('trabalho',          2500.00,  4000.00),
    ('estudos',           1800.00,  3000.00),
    ('edição de vídeo',   6000.00, 10000.00),
    ('programação',       3000.00,  5500.00);

INSERT INTO usuario (telefone, email, nome, cidade, estado, dt_cadastro, dt_nasc, id_perfil) VALUES
    ('(84) 90000-0001', 'Ana.Lima@Example.com',    'Ana Lima',      'Natal',       'RN', '2026-03-10 09:15', '2001-05-22', 1),
    ('(84) 90000-0002', 'bruno.souza@example.com', 'Bruno Souza',   'Parnamirim',  'RN', '2026-04-02 14:30', '1995-11-03', 2),
    (NULL,              'carla.dias@example.com',  'Carla Dias',    'João Pessoa', 'PB', '2026-06-18 19:00', '2004-02-14', 3),
    ('(85) 90000-0004', 'diego.melo@example.com',  'Diego Melo',    'Fortaleza',   'CE', '2026-08-25 11:45', '1990-08-30', 4),
    ('(81) 90000-0005', 'elisa.rocha@example.com', 'Elisa Rocha',   'Recife',      'PE', '2026-10-05 16:20', '1999-12-09', 5);

INSERT INTO app_de_interesse (requisito, nome, descricao) VALUES
    ('GPU com 8 GB, 16 GB de RAM',      'Cyberpunk 2077',  'Jogo de RPG em mundo aberto'),
    ('CPU de 4 núcleos, 8 GB de RAM',   'LibreOffice',     'Pacote de escritório'),
    ('GPU com 6 GB, 32 GB de RAM',      'DaVinci Resolve', 'Editor de vídeo profissional'),
    ('CPU de 4 núcleos, 16 GB de RAM',  'Docker',          'Execução de contêineres para desenvolvimento'),
    ('CPU de 2 núcleos, 4 GB de RAM',   'Anki',            'Cartões de revisão');

INSERT INTO tutorial (video_link, objetivo, tema, data) VALUES
    ('https://videos.example.com/montagem', 'Montar um PC do zero',          'Montagem',       '2026-02-01'),
    ('https://videos.example.com/pasta',    'Trocar a pasta térmica',        'Manutenção',     '2026-03-15'),
    (NULL,                                  'Instalar o sistema operacional','Software',       '2026-05-20'),
    ('https://videos.example.com/limpeza',  'Limpar o gabinete',             'Manutenção',     '2026-07-08'),
    (NULL,                                  'Atualizar a BIOS',              'Configuração',   '2026-09-12');

INSERT INTO passos (descricao, imagem, video_link, titulo, id_tutorial) VALUES
    ('Encaixe o processador no soquete alinhando a marcação.', 'passos/cpu.png',   NULL, 'Instalar o processador', 1),
    ('Encaixe os módulos de memória até ouvir o clique.',      'passos/ram.png',   NULL, 'Instalar a memória',     1),
    ('Limpe a pasta antiga com álcool isopropílico.',          'passos/pasta.png', NULL, 'Remover a pasta antiga', 2),
    ('Grave a imagem do sistema em um pendrive.',              NULL,               NULL, 'Criar o pendrive',       3),
    ('Retire a poeira dos filtros com um pincel.',             NULL,               NULL, 'Limpar os filtros',      4);

INSERT INTO item (nome, tipo, preco_total, notificar_promo, imagem) VALUES
    ('AMD Ryzen 5 5600',            'processador',    799.90, TRUE,  'itens/r5-5600.png'),
    ('NVIDIA GeForce RTX 4060 8GB', 'placa de vídeo', 1999.90, TRUE,  'itens/rtx4060.png'),
    ('Memória 16GB DDR4 3200MHz',   'memória',        289.90, FALSE, 'itens/ddr4-16.png'),
    ('SSD NVMe 1TB',                'armazenamento',  399.90, FALSE, 'itens/nvme-1tb.png'),
    ('Fonte 650W 80 Plus Bronze',   'fonte',          349.90, FALSE, 'itens/fonte-650.png');

INSERT INTO montagem (nome, descricao, dt_criacao) VALUES
    ('PC Gamer 1080p',       'Montagem para jogos em Full HD',   '2026-03-12 10:00'),
    ('PC de Escritório',     'Montagem econômica para trabalho', '2026-04-05 15:00'),
    ('PC do Estudante',      NULL,                               '2025-11-20 20:00'),
    ('Estação de Edição',    'Montagem para edição de vídeo',    '2026-08-28 09:30'),
    ('PC do Desenvolvedor',  'Montagem para programação',        '2026-10-07 18:10');

INSERT INTO oferta (nome, tipo, descricao, preco, imagem) VALUES
    ('Kit Ryzen 5 5600 + Fonte 650W', 'kit',  'Processador e fonte no mesmo pacote', 1049.90, 'ofertas/kit.png'),
    ('RTX 4060 com cupom',        'cupom',    'Use o cupom SINAPSE10',            1849.90, NULL),
    ('RTX 4060 semana gamer',     'promoção', 'Preço válido durante a semana',    1899.90, 'ofertas/rtx.png'),
    ('SSD 1TB relâmpago',         'promoção', 'Estoque limitado',                  349.90, NULL),
    ('Gabinete com 3 ventoinhas', 'cupom',    'Item ainda não cadastrado no site', 259.90, NULL);

INSERT INTO fornecedor (nome, link_site) VALUES
    ('Potiguar Hardware', 'https://potiguarhardware.example.com'),
    ('TechNordeste',      'https://technordeste.example.com'),
    ('Byte Store',        'https://bytestore.example.com'),
    ('PC Center Natal',   'https://pccenternatal.example.com'),
    ('Sertão Peças',   'https://sertaopecas.example.com');

INSERT INTO seleciona (id_perfil, id_app) VALUES (1,1), (2,2), (3,5), (4,3), (5,4);
INSERT INTO acessa (id_usuario, numero_passo) VALUES (1,1), (1,2), (2,3), (3,4), (4,5);
INSERT INTO compoe (id_item, id_montagem) VALUES (1,1), (2,1), (3,2), (4,4), (1,5);
INSERT INTO favorita_item (id_usuario, id_item) VALUES (1,2), (2,3), (3,4), (4,2), (5,1);
INSERT INTO favorita_montagem (id_usuario, id_montagem) VALUES (1,1), (2,2), (3,3), (4,4), (5,5);
INSERT INTO oferece (id_item, id_oferta) VALUES (1,1), (2,2), (2,3), (4,4), (5,1);
INSERT INTO envia (id_oferta, id_fornecedor) VALUES (1,1), (2,2), (3,3), (4,1), (5,4);

-- Comando B2. Desativar a notificação de promoção de todos os itens.
UPDATE item SET notificar_promo = FALSE;

-- Comando B3. Corrigir a cidade do usuário de ID 3 (condição simples).
UPDATE usuario SET cidade = 'Campina Grande' WHERE id_usuario = 3;

-- Comando B4. Baixar o preço das promoções acima de R$ 1.000 (condição composta).
UPDATE oferta SET preco = 1799.90 WHERE tipo = 'promoção' AND preco > 1000;

-- Comando B5. Atualizar telefone e cidade do usuário Bruno (dois campos).
UPDATE usuario SET telefone = '(84) 90000-0022', cidade = 'Natal'
WHERE email = 'bruno.souza@example.com';

-- Comando B6. Reajustar em 5% o preço das placas de vídeo (usa o valor antigo).
UPDATE item SET preco_total = preco_total * 1.05 WHERE tipo = 'placa de vídeo';

-- Comando B7. Padronizar os e-mails em minúsculas (usa função).
UPDATE usuario SET email = LOWER(email);

-- Comando B8. Limpar o histórico de passos acessados (todos os registros).
DELETE FROM acessa;

-- Comando B9. Remover o fornecedor de ID 5, sem ofertas (condição simples).
DELETE FROM fornecedor WHERE id_fornecedor = 5;

-- Comando B10. Remover o favorito do item 2 feito pelo usuário 4 (condição composta).
DELETE FROM favorita_item WHERE id_usuario = 4 AND id_item = 2;

-- Comando B11. Remover montagens criadas antes de 2026 (condição com função).
DELETE FROM montagem WHERE EXTRACT(YEAR FROM dt_criacao) < 2026;
