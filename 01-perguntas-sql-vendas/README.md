# Perguntas de negócio com SQL

**Pergunta:** a dona da rede quer saber quanto cada loja vende, qual o melhor dia da semana e quanto a chuva atrapalha o movimento, para montar a escala de baristas.

## Dados

`dados/dias_lojas.csv`: 1.029 linhas, uma por loja e dia (abril de 2026 a março de 2027), com clima, feriado, promoção, pedidos e faturamento. Dados fictícios.

## O que eu fiz

Quatro consultas em [`consultas.sql`](consultas.sql), com `GROUP BY`, `FILTER`, uma **CTE** e uma **função de janela** (`RANK() OVER`). Para comparar lojas de tamanhos diferentes, uso sempre **média por dia aberto**, nunca soma.

## Resultados

| Loja | Pedidos (1º tri/2027) | Faturamento | Ticket médio | Melhor dia | Pedidos/dia com chuva | sem chuva | Variação |
|---|---:|---:|---:|---|---:|---:|---:|
| Jardins | 3.758 | R$ 90.714,53 | R$ 24,14 | sábado | 37,2 | 45,8 | **-18,8%** |
| Centro | 2.576 | R$ 62.202,85 | R$ 24,15 | sábado | 31,4 | 39,0 | **-19,3%** |
| Parque | 2.224 | R$ 53.475,10 | R$ 24,04 | sábado | 22,5 | 28,0 | **-19,8%** |

**Recomendação:** em dia de chuva forte (previsão de 5 mm ou mais), escalar cerca de **20% menos** baristas no período de pico, nas três lojas.

## Como rodar

```python
import duckdb
con = duckdb.connect()
con.execute("CREATE TABLE vendas AS SELECT * FROM 'dados/dias_lojas.csv'")
print(con.sql(open("consultas.sql").read().split(";")[0]).df())
```

No Google Colab, envie o CSV e o `consultas.sql` e rode o código acima (o DuckDB já vem instalado).

## Limites

- A comparação com e sem chuva não separa o efeito da temperatura (dias de chuva costumam ser mais frios).
- Na consulta 4, a promoção de março parece ajudar só no Jardins (49,0 contra 40,6 pedidos por dia), mas são poucos dias: precisa de um teste com mais semanas antes de virar regra.
