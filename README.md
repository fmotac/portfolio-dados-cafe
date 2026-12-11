# Portfólio de Dados · Café Grão de Ouro

> Três projetos que respondem perguntas reais de uma rede de cafeterias com **SQL**, **painel no Looker Studio** e **Python**. Os dados são fictícios e foram criados para estudo.

**Sobre mim:** Juliana Souza *(personagem do livro)* · analista de dados júnior em formação · ex-assistente administrativa que montava relatórios no Excel “no braço” e decidiu automatizar o que fazia. Procuro minha primeira vaga de **Analista de Dados Júnior**.

📫 linkedin.com/in/seu-perfil · seu.email@exemplo.com

## Projetos

| # | Projeto | Pergunta de negócio | Ferramentas | Resultado |
|---|---|---|---|---|
| 1 | [Perguntas de negócio com SQL](01-perguntas-sql-vendas) | Quanto cada loja vende, em que dia, e quanto a chuva atrapalha? | SQL (DuckDB), CTE, função de janela | Com chuva de 5 mm ou mais, as três lojas perdem **cerca de 19%** dos pedidos por dia |
| 2 | [Painel executivo das vendas](02-painel-executivo) | Como a dona da rede acompanha lojas e delivery todo dia, sem pedir relatório? | Google Sheets, Looker Studio, BigQuery | Painel com faturamento, pedidos e ticket por loja e canal, atualizado **todo dia** |
| 3 | [Clientes em risco de sair](03-clientes-em-risco) | Para quem mandar 200 cupons de R$ 5 do programa de fidelidade? | Python, Pandas, scikit-learn | Entre os escolhidos pelo modelo, **64%** iam sair, contra 24% num sorteio: resultado estimado de **R$ 1.560** |

## Como ler este portfólio

Cada pasta tem um README com: a **pergunta**, os **dados**, o **que eu fiz**, o **resultado em número**, **como rodar** e os **limites** da análise. Comece pelo projeto 1 se quiser ver SQL; pelo 3 se quiser ver Python.

## Veja também

- [cafe-grao-de-ouro-dbt](https://github.com/fmotac/cafe-grao-de-ouro-dbt): o pipeline (BigQuery + dbt, com testes) que alimenta o painel do projeto 2.

---
*Portfólio-modelo da coleção “Profissional de Dados do Zero”, do Prof. Flávio Mota (QiMaterial). Troque a seção “Sobre mim” e os contatos pelos seus.*
