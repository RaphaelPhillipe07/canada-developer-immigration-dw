# Entrega 4 — Grafos: justificativa da abordagem

> **Equipe:** Eliezir Moreira Peixoto Neto e Raphael Phillipe da Silva Silverio
> **Disciplina:** Tópicos Avançados em Banco de Dados (TABD) — IFAL
> **Data:** 11/12/2026

## 1. Ponto de partida

As 10 perguntas do projeto foram desenhadas para um **Data Warehouse relacional/estrela**: rankings, medianas, índices e cruzamentos entre três fatos. Em um grafo de propriedades, esse tipo de resposta não é a mais natural, porque o grafo brilha quando a pergunta é sobre **relações, caminhos, ausência de ligação e similaridade** — não quando o que se quer é ordenar uma medida agregada.

Por isso, para esta entrega, mantemos as 10 respostas dos dashboards (Entrega 3) e propomos, para cada pergunta original, **uma pergunta semelhante que é mais adequada a grafos**. Em cada caso explicamos por que o grafo ganha (ou perde) para o dashboard.

## 2. Adequação de cada pergunta e pergunta alternativa

| # | Pergunta original (dashboard) | Grafo é a melhor abordagem? | Pergunta alternativa (grafo) |
|---|---|---|---|
| 1 | Quais províncias pagam os maiores salários medianos? | Não — ranking agregado; tabela/barras são melhores | Quais províncias **compartilham a mesma faixa salarial** e, portanto, pertencem ao mesmo grupo de remuneração? |
| 2 | Onde estão os brasileiros e quando chegaram? | Parcialmente — a distribuição é clara em mapa; o grafo ajuda a ver a **cadeia origem→período→destino** | Quais são os **caminhos** Brasil → período de chegada → província com maior volume de imigrantes? |
| 3 | Onde mais inquilinos comprometem 30%+ da renda? | Não — ranking; mapa é melhor | Quais províncias estão **ligadas por indicadores habitacionais semelhantes** (mesma faixa de acessibilidade)? |
| 4 | Quais províncias combinam salário alto e comunidade numerosa? | Sim — é uma **conjunção de propriedades** que o grafo expressa como duas arestas saindo do mesmo nó | Quais províncias possuem, ao mesmo tempo, `HAS_WAGE` de alta remuneração e `HAS_COMMUNITY` com grande comunidade brasileira? |
| 5 | A imigração 2011–2021 se concentrou nas províncias de maior salário? | Parcialmente — agregação por período; o grafo torna visível o **caminho** | Existe um caminho Brasil → período 2011–2021 → província cujo salário está no grupo mais alto? |
| 6 | Onde salário alto coincide com moradia acessível? | Sim — conjunção de dois perfis no mesmo nó | Quais províncias concentram, no mesmo nó, perfil salarial alto e perfil habitacional acessível? |
| 7 | Onde a comunidade é numerosa e a moradia é menos acessível? | Sim — conjunção de dois perfis | Quais províncias ligam comunidade numerosa a moradia inacessível? |
| 8 | Como se comparam os 5 maiores vs 5 menores em comunidade? | Parcialmente — o dashboard faz a mediana; o grafo revela **agrupamentos** | Quais províncias formam **comunidades** de perfil semelhante (alta vs baixa presença brasileira)? |
| 9 | Qual província tem o melhor equilíbrio (índice 0–100)? | Não — índice normalizado é um cálculo tabular; dashboard é melhor | Qual província é o **hub** (nó mais central) conectando os três perfis: salário, comunidade e moradia? |
| 10 | O que revelam as jurisdições sem salário provincial? | **Sim, muito** — o grafo destaca a **ausência de aresta** `HAS_WAGE` | Quais províncias **não possuem** a aresta `HAS_WAGE` e continuam ligadas apenas por comunidade e moradia? |

## 3. Conclusão da comparação

- **Dashboard vence** nas perguntas de **ranking e agregação** (1, 3 e 9). Para essas, o grafo não é a melhor escolha.
- **Grafo vence** nas perguntas de **relação e ausência** (4, 6, 7, 8 e 10). A vantagem está em perguntar “quais nós possuem/ não possuem tais arestas” e “quais nós se agrupam por semelhança”.
- Nas perguntas intermediárias (2 e 5), o **mapa/dashboard é mais intuitivo**, mas o grafo complementa mostrando o caminho origem→período→destino.

## 4. Modelo escolhido

Usamos um grafo de propriedades com nós agregados (não pessoas individuais, pois as fontes oficiais são agregadas por província):

- `(:Province {dguid, name, code})`
- `(:Occupation {noc, name})`
- `(:Country {name})`
- `(:Period {code, label})`
- `(:HousingIndicator {code, label, type})`
- `(:Source {code, name})`

Relações:

- `(:Province)-[:HAS_WAGE {median, low, high, reference_period}]->(:Occupation)`
- `(:Province)-[:HAS_COMMUNITY {count, census_year}]->(:Country {name:'Brazil'})`
- `(:Province)-[:ARRIVED_IN {period, count}]->(:Country {name:'Brazil'})`
- `(:Province)-[:HAS_HOUSING {tenure, indicator, value}]->(:HousingIndicator)`
- `(:Province)-[:SIMILAR_TO {metric}]->(:Province)` (similaridade por faixa)

O modelo está em `modelo_grafo_arrows.json` (formato Arrows.app) e na imagem `modelo_grafo_arrows.png`. Os comandos de resposta estão em `consultas_grafos.cypher` (Neo4j/Cypher) e a equivalência Oracle PGQL está documentada na seção final deste arquivo.

## 5. Equivalência em Oracle PGQL

O mesmo modelo pode ser carregado no Oracle Database como um grafo de propriedades PGQL, mantendo o escopo Oracle da disciplina:

```sql
CREATE PROPERTY GRAPH dw_canada_graph
  VERTEX TABLES (
    dim_provincia KEY (sk_provincia) LABEL Province PROPERTIES (nm_provincia AS name, sg_provincia_jobbank AS code),
    dim_ocupacao   KEY (sk_ocupacao)  LABEL Occupation PROPERTIES (cd_noc AS noc, nm_ocupacao_en AS name)
  )
  EDGE TABLES (
    fato_salario
      KEY (sk_provincia, sk_ocupacao, sk_tempo_salario)
      SOURCE KEY (sk_provincia) REFERENCES dim_provincia
      DESTINATION KEY (sk_ocupacao) REFERENCES dim_ocupacao
      LABEL HAS_WAGE
      PROPERTIES (vl_salario_mediano AS median)
  );
```

Exemplo de consulta PGQL equivalente à Q4′:

```sql
SELECT p.name, w.median, c.count
FROM MATCH (p:Province)-[w:HAS_WAGE]->(:Occupation),
     MATCH (p:Province)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
WHERE w.median >= 45.67 AND cm.count >= 1122.5
ORDER BY w.median DESC;
```

> Como o ambiente de execução disponível é o Oracle 21c XE, que exige a opção de grafo para PGQL, entregamos os comandos **Cypher (Neo4j)** como executáveis de referência e os comandos **PGQL** como mapeamento para Oracle. Os result sets estão em `resultados_grafos.md`.
