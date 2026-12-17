-- Sinapse | Atividade 3 | Script SELECT (PostgreSQL)

-- Comando C1. Listar todos os campos de todos os itens.
SELECT * FROM item;

-- Comando C2. Nome e preço dos itens abaixo de R$ 500 (condição simples).
SELECT nome, preco_total FROM item WHERE preco_total < 500;

-- Comando C3. Usuários do RN cadastrados a partir de abril de 2026 (condição composta).
SELECT nome, email, cidade FROM usuario
WHERE estado = 'RN' AND dt_cadastro >= '2026-04-01';

-- Comando C4. Quantidade e menor preço das ofertas de cada tipo, só as abaixo de R$ 2.000.
SELECT tipo, COUNT(*) AS quantidade, MIN(preco) AS menor_preco
FROM oferta
WHERE preco < 2000
GROUP BY tipo;

-- Comando C5. Itens com preço acima da média (SELECT aninhado).
SELECT nome, preco_total FROM item
WHERE preco_total > (SELECT AVG(preco_total) FROM item);
