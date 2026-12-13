# PGQL — status e orientação de execução

## Como executar o PGQL

1. Usar **Oracle Database 23ai Free** (https://www.oracle.com/database/free/) ou um Oracle com **Graph Server**.
2. Criar o grafo de propriedades com o bloco `CREATE PROPERTY GRAPH` de `consultas_grafos.pgql`.
3. Executar as consultas Q01′–Q10′ na ferramenta PGQL (SQLcl/PGQL, Graph Studio ou `pgql` CLI).
4. Conferir os result sets com `resultados_grafos.md`.

## Equivalência já documentada

A seção 5 de `justificativa_grafos.md` traz o mapeamento entre o modelo Cypher (Neo4j) e o `CREATE PROPERTY GRAPH` do Oracle. As consultas `consultas_grafos.pgql` são a tradução direta das `consultas_grafos.cypher`.
