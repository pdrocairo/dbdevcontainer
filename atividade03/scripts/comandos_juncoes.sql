-- Sinapse | Atividade 3 | Script SELECT com junções (PostgreSQL)

-- Comando D1. Usuários e seus perfis (duas tabelas, INNER JOIN).
SELECT u.nome, p.tipo_perfil, p.orcamento_max
FROM usuario u
INNER JOIN perfil p ON p.id_perfil = u.id_perfil;

-- Comando D2. Comparação de preços: ofertas de cada item (três tabelas, INNER JOIN).
SELECT i.nome AS item, o.nome AS oferta, o.preco
FROM item i
INNER JOIN oferece oc ON oc.id_item = i.id_item
INNER JOIN oferta o ON o.id_oferta = oc.id_oferta
ORDER BY i.nome, o.preco;

-- Comando D3. Todos os itens e as montagens que os usam, inclusive itens sem montagem (LEFT OUTER JOIN).
SELECT i.nome AS item, m.nome AS montagem
FROM item i
LEFT OUTER JOIN compoe c ON c.id_item = i.id_item
LEFT OUTER JOIN montagem m ON m.id_montagem = c.id_montagem;

-- Comando D4. Itens e ofertas, incluindo itens sem oferta e ofertas sem item (FULL OUTER JOIN).
SELECT i.nome AS item, o.nome AS oferta, o.preco
FROM item i
FULL OUTER JOIN oferece oc ON oc.id_item = i.id_item
FULL OUTER JOIN oferta o ON o.id_oferta = oc.id_oferta;
