# Clientes em risco de sair do programa de fidelidade

**Pergunta:** com R$ 1.000 de orçamento (200 cupons de R$ 5), **para quem** mandar o cupom de retenção, para salvar o maior número de clientes?

## Dados

Retrato de 2.400 clientes em 28/02/2027 (compras nos últimos 90 dias, dias desde a última compra, ticket, delivery, reclamação, distância até a loja) e quem saiu em março. Dados fictícios do kit do livro; **o CSV não está neste repositório** (dado de cliente não vai para o GitHub, mesmo fictício).

## O que eu fiz

1. **Regressão logística com pesos balanceados** (scikit-learn), treinada em 75% dos clientes e testada nos outros 25%.
2. **Sem a faixa etária**: com e sem ela o resultado foi o mesmo (recall 0,73), então ela saiu, pela regra de minimização da LGPD.
3. Ordenei os clientes pela **chance de sair** e escolhi os primeiros, até o limite do orçamento.
4. A lista final tem **só o código do cliente e a chance**: quem envia o cupom não precisa de mais nada.

## Resultados

| No teste (600 clientes) | Clientes que saíram de verdade |
|---|---:|
| 50 escolhidos pelo modelo | **32 (64%)** |
| 50 sorteados ao acaso | cerca de 12 (24%) |

Supondo que **1 em cada 3** clientes que iam sair fica por causa do cupom (estimativa do marketing, não medida): cerca de **43 clientes salvos**, que valem R$ 2.560 em compras, para um custo de R$ 1.000. **Resultado estimado: R$ 1.560.**

## Como rodar

Abra [`clientes_em_risco.ipynb`](clientes_em_risco.ipynb) no Google Colab, envie o `clientes_fidelidade.csv` do kit do livro e execute as células em ordem.

## Limites e cuidados

- O efeito do cupom (1 em 3) é uma **estimativa**: a próxima campanha deve guardar um grupo sem cupom para medir de verdade.
- Clientes de 60 anos ou mais recebem um pouco menos cupons (38% contra 40% a 41% na base), explicado em parte por morarem mais perto da loja. É acompanhado a cada envio.
- O modelo foi treinado com um único mês de saídas; deve ser refeito a cada trimestre.
