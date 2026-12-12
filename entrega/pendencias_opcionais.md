# Pendências opcionais — Entrega 4 (Grafos)

> Este arquivo lista melhorias **opcionais** para a Entrega 4 ficar ainda mais completa. Nada aqui bloqueia a entrega atual; são aprimoramentos que aumentam a nota e a clareza para o professor.

## Prioridade alta

### 1. Integrar os grafos ao trabalho escrito (DOCX/PDF)
- [x] `docs/dw_canada.docx` ganhou a **Seção 11 — Grafos** (modelo, tabela de adequação, Cypher e conclusões) e os anexos foram renumerados para 12 — feito.
- [x] `docs/dw_canada.pdf` passou a **83 páginas** com o **Apêndice B — Grafos** mesclado — feito.
- [ ] Reexportar o PDF a partir do DOCX atualizado no Google Docs para o sumário ficar perfeitamente sincronizado (o PDF atual usa o Apêndice B porque a reexportação exige Google Docs).
- **Impacto:** o professor pede o “Trabalho Escrito” com o modelo, comandos e conclusões.

### 2. Validar o modelo no Arrows.app
- [x] O JSON foi **ajustado para o formato canônico do Arrows.app** (`position` e `style` em cada nó/aresta) — feito.
- [ ] Importar `entrega/grafos/modelo_grafo_arrows.json` no Arrows.app e conferir se abre corretamente (validação visual pendente).
- [ ] Salvar um screenshot da tela do Arrows.app como evidência visual.
- **Impacto:** garante que o “Modelo desenvolvido no Arrows.app” é realmente compatível com a ferramenta.

### 3. Executar as consultas Cypher em um Neo4j real
- [x] Guia de execução criado em `entrega/grafos/NEO4J.md` (Neo4j Desktop, AuraDB ou Docker) — feito.
- [ ] Instalar/usar Neo4j Desktop, AuraDB Free ou Neo4j em Docker (pendente de ambiente).
- [ ] Carregar os nós e arestas do `consultas_grafos.cypher` e executar Q01′–Q10′.
- [ ] Exportar os result sets/screenshots e substituir os derivados em `resultados_grafos.md`.
- **Impacto:** substitui os result sets derivados por evidência de execução real do grafo.

## Prioridade média

### 4. Criar arquivo PGQL executável
- [x] `entrega/grafos/consultas_grafos.pgql` criado com `CREATE PROPERTY GRAPH` e as 10 consultas Q01′–Q10′ — feito.
- [x] Bloqueio documentado em `entrega/grafos/PGQL.md`: o Oracle XE 21c não inclui Graph Server/Property Graph; a validação executável exige Oracle 23ai ou Graph Server. A execução equivalente foi feita no Neo4j (`neo4j_execucao.txt`).

### 5. Gerar mais visualizações de grafos
- [x] Q04′ (conjunção de perfis), Q08′ (comunidades), Q09′ (hub) e Q10′ refinada — imagens geradas em `entrega/grafos/grafo_q04_perfis.png`, `grafo_q08_comunidades.png`, `grafo_q09_hub.png` e `grafo_q10_ausencia_salarial.png`.
- **Impacto:** cumpre melhor “Apresentar os Grafos (Imagem ou Formato Tabela)”.

### 6. Popular as arestas `SIMILAR_TO` e completar as demais relações
- [x] `consultas_grafos.cypher` atualizado: `ARRIVED_IN` para todas as províncias, `CONCENTRATES`, `HAS_HOUSING` (13 províncias), `SOURCED_FROM` e `SIMILAR_TO` (pares salariais e habitacionais).
- **Impacto:** as consultas Q01′, Q03′, Q05′, Q06′, Q07′ e Q09′ passam a ter as arestas necessárias.

### 7. Slides específicos de grafos
- [x] Deck criado em `entrega/slides-grafos/index.html` com modelo, tabela de adequação, as 10 perguntas adaptadas e a conclusão — feito.
- [x] Link adicionado no site `entrega/index.html` e no `entrega/LEIA-ME.md`.
- **Impacto:** cumpre “Apresentação do Trabalho COM SLIDES” com foco nos grafos.

## Prioridade baixa

### 8. Publicar o site no GitHub Pages
- [ ] Fazer o merge da branch `entrega-grafos` (ou do PR) na `main` — pendente de merge.
- [ ] Conferir que `docs/` continua publicando o PDF de 83 páginas e o dashboard — após o merge.
- [x] Link do site no README: `entrega/index.html` já é citado no status e na árvore do `README.md`.
- **Impacto:** o professor abre uma URL em vez de baixar a pasta.

### 9. Comparação visual lado a lado
- [x] Página `entrega/grafos/comparacao_visual.html` criada com dashboard (Oracle) × grafo para Q04, Q06, Q07, Q08 e Q10 — feito.
- [x] Link adicionado no site `entrega/index.html`.
- **Impacto:** torna a avaliação “qual abordagem é mais apropriada” imediata e visual.

### 10. Revisão de consistência
- [x] Propriedades das arestas (`median`, `count`, `value`) conferidas entre `CREATE`, queries Cypher e imagens — feito.
- [x] Thresholds (45,67; 1.122,5; 33,30) conferidos e iguais aos dashboards — feito.
- [x] Links do site, `slides-grafos` e `comparacao_visual.html` testados com HTTP 200 — feito.
- **Impacto:** evita divergências entre entrega textual e comandos.
