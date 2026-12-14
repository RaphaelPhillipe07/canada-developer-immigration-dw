# Entrega 4 — Grafos: comparação dashboard × grafo e result sets

## 1. Verdict por pergunta

| # | Pergunta original | Dashboard | Grafo | Abordagem mais apropriada |
|---|---|---|---|---|
| 1 | Maiores salários medianos | Excelente (ranking/tabela) | Fraco (sem relação) | **Dashboard** |
| 2 | Brasileiros por província e período | Excelente (mapa/barras) | Bom (caminho origem→destino) | Dashboard; grafo complementa |
| 3 | Inquilinos com moradia cara | Excelente (mapa/rank) | Fraco | **Dashboard** |
| 4 | Salário alto + comunidade numerosa | Bom (tabela) | Excelente (duas arestas no mesmo nó) | **Grafo** |
| 5 | Residência permanente 2011–2021 × salário | Bom (dispersão) | Bom (caminho período→província) | Empate; dashboard mais intuitivo |
| 6 | Salário alto + moradia acessível | Bom (tabela) | Excelente (conjunção de perfis) | **Grafo** |
| 7 | Comunidade numerosa + moradia inacessível | Bom (tabela) | Excelente (conjunção de perfis) | **Grafo** |
| 8 | 5 maiores vs 5 menores comunidades | Bom (medianas) | Excelente (agrupamento/communities) | **Grafo** |
| 9 | Melhor equilíbrio (índice 0–100) | Excelente (índice/rank) | Fraco (índice não é relação) | **Dashboard** |
| 10 | Jurisdições sem salário provincial | Bom (tabela) | Excelente (ausência de aresta) | **Grafo** |

## 2. Result sets das perguntas alternativas (grafos)

Os valores abaixo são os result sets dos comandos Cypher de `consultas_grafos.cypher`, executados em 14/12/2026 no **Neo4j Community 5.26.0**, a partir de um banco vazio. O log `neo4j_execucao_20261214.txt` registra cada consulta junto com a sua saída, e `neo4j_browser/Q01.png` a `Q10.png` mostram cada consulta e o resultado no Neo4j Browser. Os valores são os mesmos do log anterior (`neo4j_execucao.txt`, 11/12), que só tem as saídas; as colunas da Q2′ e da Q5′ foram renomeadas para `residentes_permanentes_2011_2021`. As linhas de cada tabela seguem a ordem do log.

### Q1′ — Mesma faixa salarial

| Província | Província similar | Mediana (CAD/h) |
|---|---|---|
| Alberta | Saskatchewan | 48,08 |
| Alberta | Ontario | 48,08 |
| New Brunswick | Quebec | 45,67 |
| Ontario | Saskatchewan | 48,08 |
| Ontario | Alberta | 48,08 |
| Quebec | New Brunswick | 45,67 |
| Saskatchewan | Alberta | 48,07 |
| Saskatchewan | Ontario | 48,07 |

São 8 linhas porque cada par aparece nos dois sentidos e a tolerância de CAD 0,01/h inclui Saskatchewan (48,07) na faixa de Alberta e Ontario (48,08). Pares únicos: Alberta–Ontario, Alberta–Saskatchewan, Ontario–Saskatchewan e New Brunswick–Quebec.

### Q2′ — Caminho período 2011–2021 → província → Brasil

Percorre `(:Period)-[:CONCENTRATES]->(:Province)-[:HAS_COMMUNITY]->(:Country {name:'Brazil'})`.

| Província | Pessoas que obtiveram residência permanente em 2011–2021 |
|---|---|
| Ontario | 12.070 |
| British Columbia | 6.065 |
| Quebec | 5.285 |
| Alberta | 1.985 |
| Manitoba | 1.495 |
| Nova Scotia | 305 |
| Saskatchewan | 220 |
| New Brunswick | 205 |
| Prince Edward Island | 60 |
| Newfoundland and Labrador | 50 |

### Q3′ — Províncias com inacessibilidade semelhante

| Província | Província similar | Inacessibilidade (%) |
|---|---|---|
| Alberta | Manitoba | 34,0 |
| Manitoba | Saskatchewan | 33,5 |
| Manitoba | Alberta | 33,5 |
| Quebec | Yukon | 25,2 |
| Saskatchewan | Manitoba | 33,1 |
| Yukon | Quebec | 24,9 |

A coluna de inacessibilidade é o valor da primeira província. Pares únicos com diferença de até 0,5 ponto: Alberta–Manitoba (34,0 × 33,5), Manitoba–Saskatchewan (33,5 × 33,1) e Quebec–Yukon (25,2 × 24,9).

### Q4′ — Salário alto + comunidade numerosa (mesmo nó)

| Província | Salário mediano (CAD/h) | Brasileiros |
|---|---|---|
| British Columbia | 52,40 | 8.765 |
| Ontario | 48,08 | 23.120 |
| Alberta | 48,08 | 3.800 |
| Quebec | 45,67 | 9.700 |

### Q5′ — Caminho residência permanente 2011–2021 → salário alto

| Província | Pessoas que obtiveram residência permanente em 2011–2021 | Salário mediano |
|---|---|---|
| Ontario | 12.070 | 48,08 |
| British Columbia | 6.065 | 52,40 |
| Quebec | 5.285 | 45,67 |
| Alberta | 1.985 | 48,08 |
| Saskatchewan | 220 | 48,07 |
| New Brunswick | 205 | 45,67 |

### Q6′ — Salário alto + moradia acessível

| Província | Salário mediano | Inacessibilidade (%) |
|---|---|---|
| Quebec | 45,67 | 25,2 |
| New Brunswick | 45,67 | 28,0 |
| Saskatchewan | 48,07 | 33,1 |

### Q7′ — Comunidade numerosa + moradia inacessível

| Província | Brasileiros | Inacessibilidade (%) |
|---|---|---|
| Ontario | 23.120 | 38,4 |
| British Columbia | 8.765 | 37,8 |
| Alberta | 3.800 | 34,0 |
| Manitoba | 1.810 | 33,5 |

### Q8′ — Comunidades por presença brasileira

| Grupo | Províncias | Quantidade |
|---|---|---|
| ALTA | British Columbia, Ontario, Quebec, Alberta, Manitoba | 5 |
| BAIXA | Nova Scotia, Saskatchewan, New Brunswick, Newfoundland and Labrador, Prince Edward Island | 5 |

### Q9′ — Hubs (nós mais centrais)

| Província | Grau | Tipos de aresta |
|---|---|---|
| Ontario | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| Alberta | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| Quebec | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| Saskatchewan | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| New Brunswick | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| Manitoba | 5 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING, SIMILAR_TO |
| British Columbia | 4 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING |
| Newfoundland and Labrador | 4 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING |
| Nova Scotia | 4 | HAS_WAGE, HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING |
| Prince Edward Island | 3 | HAS_COMMUNITY, ARRIVED_IN, HAS_HOUSING |
| Yukon | 2 | HAS_COMMUNITY, HAS_HOUSING |
| Northwest Territories | 2 | HAS_COMMUNITY, HAS_HOUSING |
| Nunavut | 2 | HAS_COMMUNITY, HAS_HOUSING |

Seis províncias empatam com grau 5. O grau conta só as arestas que saem da província; nas 13 jurisdições, cada tipo aparece uma vez, por isso grau e número de tipos coincidem. O empate mostra que, neste modelo agregado, “centralidade” mede cobertura de dados, não importância da província.

### Q10′ — Ausência da aresta HAS_WAGE

| Província | Brasileiros | Inacessibilidade (%) |
|---|---|---|
| Prince Edward Island | 85 | 30,2 |
| Northwest Territories | 10 | 15,6 |
| Nunavut | 10 | 5,2 |
| Yukon | 0 | 24,9 |

## 3. Conclusões

1. Para **ranking, índice e agregação**, o dashboard é superior; o grafo não agrega valor (Q1, Q3, Q9). No Q9′, o “hub” empata seis províncias com grau 5, o que confirma que o índice do dashboard responde melhor à pergunta original.
2. Para **conjunção de perfis e ausência de relação**, o grafo é superior: expressa “possui/não possui” como aresta e evita junções em várias tabelas (Q4, Q6, Q7, Q8, Q10).
3. A pergunta Q10 é o melhor exemplo do diferencial do grafo: ela é natural em Cypher (`WHERE NOT EXISTS { (p)-[:HAS_WAGE]->() }`) e trabalhosa em SQL relacional.
4. Recomendamos manter os **dashboards para as respostas de gestão** e usar o **grafo para análise relacional/estrutural** do modelo.
