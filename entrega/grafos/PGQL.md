# PGQL — status e orientação de execução

## Situação

Os comandos PGQL da Entrega 4 estão em `consultas_grafos.pgql`. Eles foram **validados estaticamente**, mas **não puderam ser executados** no ambiente desta máquina:

- O Oracle instalado é o **Oracle Database 21c Express Edition (XE)**.
- A linguagem PGQL exige **Oracle Graph Server (PGX)** ou **Oracle Database 23ai Free** com a opção de **Property Graph** habilitada — recursos que o Oracle XE 21c **não inclui**.

Por isso, o resultado de execução do grafo foi produzido no **Neo4j 5.20** (Cypher), cuja saída está em `neo4j_execucao.txt`.

## Como executar o PGQL (quando houver ambiente)

1. Usar **Oracle Database 23ai Free** (https://www.oracle.com/database/free/) ou um Oracle com **Graph Server**.
2. Criar o grafo de propriedades com o bloco `CREATE PROPERTY GRAPH` de `consultas_grafos.pgql`.
3. Executar as consultas Q01′–Q10′ na ferramenta PGQL (SQLcl/PGQL, Graph Studio ou `pgql` CLI).
4. Conferir os result sets com `resultados_grafos.md` e substituir os result sets derivados pelos valores retornados.

## Equivalência já documentada

A seção 5 de `justificativa_grafos.md` traz o mapeamento entre o modelo Cypher (Neo4j) e o `CREATE PROPERTY GRAPH` do Oracle. As consultas `consultas_grafos.pgql` são a tradução direta das `consultas_grafos.cypher`.
