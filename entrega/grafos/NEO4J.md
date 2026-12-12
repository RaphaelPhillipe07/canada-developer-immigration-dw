# Execução das consultas de grafo no Neo4j

> As consultas da Entrega 4 estão em `consultas_grafos.cypher`. Este guia orienta como executá-las em um Neo4j real para substituir os result sets derivados por evidência de execução.

## Pré-requisitos

Escolha uma das opções:

1. **Neo4j Desktop** — baixar em https://neo4j.com/download/
2. **AuraDB Free** — banco na nuvem em https://neo4j.com/cloud/platform/aura-graph-database/
3. **Docker** (se disponível):

```bash
docker run -d --name neo4j-canada \
  -p 7474:7474 -p 7687:7687 \
  -e NEO4J_AUTH=neo4j/change_me \
  neo4j:5
```

## Passo a passo

1. Criar um banco/projeto (ou subir o container).
2. Abrir o **Neo4j Browser** (http://localhost:7474).
3. Conectar com usuário `neo4j` e a senha definida.
4. Colar o conteúdo de `consultas_grafos.cypher` no editor e executar (ou executar por blocos).
5. Executar cada consulta Q01′–Q10′ individualmente e conferir os resultados com `resultados_grafos.md`.
6. Exportar/capturar:
   - screenshot da grade de resultados do Neo4j Browser para cada consulta;
   - ou usar o Cypher `APOC.export.csv` para gerar CSVs.

## Exemplo de execução por query

No Neo4j Browser, cole apenas o bloco da consulta desejada e clique em **Run**. Por exemplo, Q10′ (ausência de aresta):

```cypher
MATCH (p:Province)
WHERE NOT EXISTS { (p)-[:HAS_WAGE]->(:Occupation) }
OPTIONAL MATCH (p)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
RETURN p.name AS provincia, cm.count AS brasileiros
ORDER BY cm.count DESC;
```

## Depois de executar

- Salvar as capturas em `entrega/grafos/screenshots/`.
- Atualizar `resultados_grafos.md` com os valores reais retornados.
- Marcar o item 3 em `pendencias_opcionais.md` como concluído.

> O ambiente desta máquina não possui Docker nem Neo4j instalado; por isso a execução ficou preparada mas pendente de um ambiente Neo4j.
