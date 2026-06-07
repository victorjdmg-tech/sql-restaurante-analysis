# Análise de dados de um restaurante com SQL

Projeto de análise sobre o banco de dados de um restaurante, construído com MySQL. A ideia foi pegar um modelo relacional realista (clientes, funcionários, produtos e pedidos) e responder perguntas que um gestor faria no dia a dia: o que vende mais, quanto cada categoria fatura, quem são os clientes que mais gastam, como os funcionários se distribuem nos atendimentos, e por aí vai.

## O banco de dados

São seis tabelas relacionadas:

| Tabela             | O que guarda                                                                 |
| ------------------ | ---------------------------------------------------------------------------- |
| `clientes`       | Cadastro de clientes (nome, CPF, contato, data de cadastro)                  |
| `funcionarios`   | Equipe do restaurante, com cargo, salário e data de admissão               |
| `produtos`       | Cardápio, com preço e categoria (Prato Principal, Aperitivo, Bebida, etc.) |
| `pedidos`        | Cada pedido feito, ligando cliente, funcionário e produto                   |
| `info_produtos`  | Ingredientes e fornecedor de cada produto                                    |
| `backup_pedidos` | Cópia de segurança da tabela de pedidos                                    |

A tabela `pedidos` é o centro do modelo: ela tem chaves estrangeiras para `clientes`, `funcionarios` e `produtos`, e é a partir dela que sai a maior parte das análises.

Uma decisão de modelagem que vale comentar: o preço de cada item não fica em `pedidos`, e sim em `produtos`. Por isso, sempre que preciso calcular o valor de um pedido, multiplico a quantidade pelo preço unitário do produto correspondente. É o tipo de detalhe que muda a forma de escrever as queries e que aparece o tempo todo em bases reais.

## Como rodar

O arquivo `Banco_De_Dados_Restaurante.sql` já inclui o `CREATE SCHEMA`, então recria o banco do zero. No MySQL:

```bash
mysql -u seu_usuario -p < Banco_De_Dados_Restaurante.sql
```

Ou abra o arquivo no MySQL Workbench e execute. Depois é só rodar as consultas de `consultas_restaurante.sql`.

## As análises

As consultas estão organizadas em quatro níveis de complexidade, em `consultas_restaurante.sql`. Cada uma responde a uma pergunta específica.

**Básico — filtros e ordenação**
Seleção de pratos principais acima de um valor, busca de clientes por padrão de nome, pedidos por status e produtos dentro de uma faixa de preço. Aqui entram `WHERE`, `LIKE`, `BETWEEN` e `ORDER BY`.

**Agregação — agrupar e resumir**
Quantos produtos existem por categoria e qual o preço médio de cada uma, total de itens vendidos por dia, categorias acima de um preço médio e a distribuição de status dos pedidos. Uso de `GROUP BY`, `HAVING` e funções agregadas (`COUNT`, `SUM`, `AVG`).

**JOINs — cruzando tabelas**
Detalhe completo dos pedidos juntando as quatro tabelas, faturamento por categoria, clientes que nunca compraram, total gasto por cliente e desempenho dos funcionários. Aqui mostro a diferença prática entre `INNER JOIN` (só quem tem correspondência) e `LEFT JOIN` (que mantém clientes ou funcionários mesmo sem pedidos — útil pra auditoria de ausência).

**Avançado — subqueries e funções de janela**
Produtos acima da média geral de preço, ranking de mais vendidos comparando `RANK`, `DENSE_RANK` e `ROW_NUMBER`, ranking de faturamento dentro de cada categoria com `PARTITION BY`, total por cliente via subquery correlacionada, e ingredientes de cada produto.

## O que esse projeto cobre

- Modelagem relacional com chaves primárias, estrangeiras e índices
- Filtros, operadores lógicos e ordenação
- Agregações com `GROUP BY` e `HAVING`
- Todos os tipos de `JOIN` e quando usar cada um
- Subqueries simples e correlacionadas
- Funções de janela (window functions) para ranking
- Tratamento de valores nulos com `COALESCE`
- Uma view (`resumo_pedido`) que consolida pedidos com dados de cliente, funcionário e produto
- Duas funções (`BuscaIngredientesProduto` e `mediaPedido`), a segunda usando lógica condicional com `CASE`

## Ferramentas

MySQL 8.0 e MySQL Workbench.

## Arquivos do repositório

- `Banco_De_Dados_Restaurante.sql` — dump completo do banco (estrutura, dados, view e funções)
- `consultas_restaurante.sql` — todas as consultas analíticas, comentadas e separadas por nível
- `README.md` — este arquivo
