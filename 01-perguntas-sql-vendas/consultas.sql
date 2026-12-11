-- Perguntas de negócio do Café Grão de Ouro, respondidas com SQL
-- Banco: DuckDB (roda no Google Colab ou no seu computador). Tabela: vendas, criada a partir de dados/dias_lojas.csv
-- CREATE TABLE vendas AS SELECT * FROM 'dados/dias_lojas.csv';

-- 1) Quanto cada loja vendeu no 1º trimestre de 2027, e qual o ticket médio?
SELECT loja,
       SUM(pedidos)                                  AS pedidos,
       ROUND(SUM(faturamento), 2)                    AS faturamento,
       ROUND(SUM(faturamento) / SUM(pedidos), 2)     AS ticket_medio
FROM vendas
WHERE data >= '2027-01-01'
GROUP BY loja
ORDER BY faturamento DESC;

-- 2) Qual o melhor dia da semana de cada loja? (média por dia aberto, nunca soma)
WITH por_dia AS (
    SELECT loja, dia_semana, ROUND(AVG(faturamento), 2) AS faturamento_medio,
           RANK() OVER (PARTITION BY loja ORDER BY AVG(faturamento) DESC) AS posicao
    FROM vendas
    GROUP BY loja, dia_semana
)
SELECT loja, dia_semana, faturamento_medio
FROM por_dia
WHERE posicao = 1
ORDER BY loja;

-- 3) Quanto a chuva (5 mm ou mais) derruba os pedidos de cada loja?
SELECT loja,
       ROUND(AVG(pedidos) FILTER (WHERE chuva_mm >= 5), 1) AS pedidos_com_chuva,
       ROUND(AVG(pedidos) FILTER (WHERE chuva_mm < 5), 1)  AS pedidos_sem_chuva,
       ROUND(100 * (AVG(pedidos) FILTER (WHERE chuva_mm >= 5) / AVG(pedidos) FILTER (WHERE chuva_mm < 5) - 1), 1) AS variacao_pct
FROM vendas
GROUP BY loja
ORDER BY loja;

-- 4) A promoção de março aumentou o movimento? (dias com e sem promoção, em março de 2027)
SELECT loja,
       ROUND(AVG(pedidos) FILTER (WHERE promocao = 1), 1) AS pedidos_com_promo,
       ROUND(AVG(pedidos) FILTER (WHERE promocao = 0), 1) AS pedidos_sem_promo
FROM vendas
WHERE data >= '2027-03-01'
GROUP BY loja
ORDER BY loja;
