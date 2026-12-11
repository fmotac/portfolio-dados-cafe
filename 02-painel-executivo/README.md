# Painel executivo das vendas

**Pergunta:** como a dona da rede acompanha faturamento, pedidos e ticket médio de cada loja e do delivery **sem pedir um relatório toda semana**?

![Painel executivo: faturamento, pedidos e ticket médio](painel_topo.png)

## Dados

- **Versão 1:** planilha de vendas tratada no **Google Sheets** (limpeza de nomes de produto, duplicados e valores faltantes).
- **Versão atual:** tabela `producao.vendas_diarias` no **BigQuery**, alimentada todo dia às 6h por um pipeline com dbt ([ver repositório](https://github.com/fmotac/cafe-grao-de-ouro-dbt)).

## O que eu fiz

- Três cartões (faturamento, pedidos, ticket médio) com o ticket calculado como **soma do faturamento ÷ soma dos pedidos**, e não como média de médias.
- Um gráfico de barras com **título que conta a conclusão**, e não só o assunto: “Com o delivery, Jardins fatura 57% mais que o Parque (sem ele, 69%)”.
- Controles de período, loja e canal, e uma nota com a **fonte** e o horário de atualização.

![Série diária de loja e delivery](painel_serie.png)

## Resultado

No 1º trimestre de 2027: **R$ 278,5 mil**, **10.781 pedidos** e ticket médio de **R$ 25,83**, somando lojas e delivery. O delivery tem ticket maior (R$ 31,44).

## Limites

- O painel mostra o que aconteceu; não explica por quê. As causas (chuva, promoção) estão no [projeto 1](../01-perguntas-sql-vendas).
- Os números do painel dependem do pipeline: se ele falhar às 6h, o painel mostra o dia anterior (por isso a nota de atualização).
