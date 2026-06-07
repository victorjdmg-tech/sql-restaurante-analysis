-- =====================================================================
-- PROJETO: Análise do banco de dados RESTAURANTE
-- Autor: Victor José de Morais Garcia
-- SGBD: MySQL 8.0
-- Descrição: Consultas analíticas sobre um restaurante, organizadas
--            por nível de complexidade. Cada query responde a uma
--            pergunta de negócio real.
--
-- Observação de modelagem: a coluna `preco` em `pedidos` é NULL.
-- O preço unitário vive em `produtos`. Por isso, todo cálculo de
-- valor de pedido usa pedidos.quantidade * produtos.preco.
-- =====================================================================

use restaurante;

-- =====================================================================
-- NÍVEL 1 — CONSULTAS BÁSICAS (filtros, ordenação, LIKE)
-- =====================================================================

-- 1.1 Pratos principais acima de R$ 35, do mais caro ao mais barato

SELECT nome, preco, categoria
FROM produtos
WHERE categoria = 'Prato Principal'
  AND preco > 35
ORDER BY preco DESC;

-- 1.2 Clientes cujo nome começa com a letra "M"
SELECT nome, email
FROM clientes
WHERE nome LIKE 'M%'
ORDER BY nome;

-- 1.3 Pedidos não concluídos (pendentes ou sem status definido)
SELECT id_pedido, id_cliente, data_pedido, status
FROM pedidos
WHERE status <> 'Concluído' OR status IS NULL
ORDER BY data_pedido;

-- 1.4 Produtos por faixa de preço (entre R$ 5 e R$ 15 — aperitivos/bebidas)
SELECT nome, preco, categoria
FROM produtos
WHERE preco BETWEEN 5 AND 15
ORDER BY preco;


-- =====================================================================
-- NÍVEL 2 — AGREGAÇÃO (GROUP BY, HAVING, funções agregadas)
-- =====================================================================

-- 2.1 Quantos produtos existem por categoria
SELECT categoria, COUNT(*) AS total_produtos, AVG(preco) AS preco_medio
FROM produtos
GROUP BY categoria
ORDER BY total_produtos DESC;

-- 2.2 Quantidade total de itens vendidos por dia
SELECT data_pedido, SUM(quantidade) AS total_itens, COUNT(*) AS qtd_pedidos
FROM pedidos
GROUP BY data_pedido
ORDER BY data_pedido;

-- 2.3 Categorias com preço médio acima de R$ 30 (filtro pós-agregação)
SELECT categoria, AVG(preco) AS preco_medio
FROM produtos
GROUP BY categoria
HAVING AVG(preco) > 30
ORDER BY preco_medio DESC;

-- 2.4 Status dos pedidos: distribuição
SELECT
  COALESCE(status, 'Sem status') AS situacao,
  COUNT(*) AS total
FROM pedidos
GROUP BY status
ORDER BY total DESC;


-- =====================================================================
-- NÍVEL 3 — JOINS (múltiplas tabelas)
-- =====================================================================

-- 3.1 Detalhe completo dos pedidos: cliente, funcionário, produto e valor
SELECT
  p.id_pedido,
  c.nome              AS cliente,
  f.nome              AS funcionario,
  pr.nome             AS produto,
  p.quantidade,
  pr.preco            AS preco_unitario,
  (p.quantidade * pr.preco) AS valor_total,
  p.data_pedido
FROM pedidos p
INNER JOIN clientes     c  ON c.id_cliente     = p.id_cliente
INNER JOIN funcionarios f  ON f.id_funcionario = p.id_funcionario
INNER JOIN produtos     pr ON pr.id_produto    = p.id_produto
ORDER BY valor_total DESC;

-- 3.2 Faturamento total por categoria de produto
SELECT
  pr.categoria,
  SUM(p.quantidade * pr.preco) AS faturamento
FROM pedidos p
INNER JOIN produtos pr ON pr.id_produto = p.id_produto
GROUP BY pr.categoria
ORDER BY faturamento DESC;

-- 3.3 Clientes que nunca fizeram pedido (auditoria de ausência)
SELECT c.id_cliente, c.nome, c.email
FROM clientes c
LEFT JOIN pedidos p ON p.id_cliente = c.id_cliente
WHERE p.id_pedido IS NULL
ORDER BY c.nome;

-- 3.4 Total gasto por cliente (clientes sem pedido aparecem com 0)
SELECT
  c.nome,
  COALESCE(SUM(p.quantidade * pr.preco), 0) AS total_gasto
FROM clientes c
LEFT JOIN pedidos  p  ON p.id_cliente  = c.id_cliente
LEFT JOIN produtos pr ON pr.id_produto = p.id_produto
GROUP BY c.id_cliente, c.nome
ORDER BY total_gasto DESC;

-- 3.5 Desempenho dos funcionários: quantos pedidos atenderam e quanto geraram
SELECT
  f.nome              AS funcionario,
  f.cargo,
  COUNT(p.id_pedido)  AS pedidos_atendidos,
  SUM(p.quantidade * pr.preco) AS faturamento_gerado
FROM funcionarios f
LEFT JOIN pedidos  p  ON p.id_funcionario = f.id_funcionario
LEFT JOIN produtos pr ON pr.id_produto    = p.id_produto
GROUP BY f.id_funcionario, f.nome, f.cargo
ORDER BY faturamento_gerado DESC;


-- =====================================================================
-- NÍVEL 4 — AVANÇADO (subqueries, window functions)
-- =====================================================================

-- 4.1 Produtos com preço acima da média geral (subquery no WHERE)
SELECT nome, preco, categoria
FROM produtos
WHERE preco > (SELECT AVG(preco) FROM produtos)
ORDER BY preco DESC;

-- 4.2 Ranking de produtos mais vendidos (por quantidade)
SELECT
  pr.nome,
  SUM(p.quantidade) AS total_vendido,
  RANK()       OVER (ORDER BY SUM(p.quantidade) DESC) AS rank_vendas,
  DENSE_RANK() OVER (ORDER BY SUM(p.quantidade) DESC) AS dense_rank_vendas,
  ROW_NUMBER() OVER (ORDER BY SUM(p.quantidade) DESC) AS row_num
FROM pedidos p
INNER JOIN produtos pr ON pr.id_produto = p.id_produto
GROUP BY pr.id_produto, pr.nome
ORDER BY total_vendido DESC;

-- 4.3 Ranking de faturamento por categoria, com produto líder de cada uma
--     (window function particionada)
SELECT
  pr.categoria,
  pr.nome,
  SUM(p.quantidade * pr.preco) AS faturamento,
  RANK() OVER (
    PARTITION BY pr.categoria
    ORDER BY SUM(p.quantidade * pr.preco) DESC
  ) AS rank_na_categoria
FROM pedidos p
INNER JOIN produtos pr ON pr.id_produto = p.id_produto
GROUP BY pr.categoria, pr.id_produto, pr.nome
ORDER BY pr.categoria, rank_na_categoria;

-- 4.4 Total gasto por cliente via subquery correlacionada no SELECT
SELECT
  c.nome,
  (SELECT COALESCE(SUM(p.quantidade * pr.preco), 0)
   FROM pedidos p
   INNER JOIN produtos pr ON pr.id_produto = p.id_produto
   WHERE p.id_cliente = c.id_cliente) AS total_gasto
FROM clientes c
ORDER BY total_gasto DESC;

-- 4.5 Ingredientes de um produto via JOIN com info_produtos
SELECT
  pr.nome      AS produto,
  ip.ingredientes,
  ip.fornecedor
FROM produtos pr
INNER JOIN info_produtos ip ON ip.id_produto = pr.id_produto
ORDER BY pr.nome;
