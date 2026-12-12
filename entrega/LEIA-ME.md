# Pacote consolidado — Data Warehouse do Canadá (4 entregas)

Pacote final do projeto (TABD/IFAL), reunindo as quatro entregas: desenho, ETL, dashboards e grafos. Inclui também o site interativo que serve como apresentação e índice do projeto.

**Equipe:** Eliezir Moreira Peixoto Neto e Raphael Phillipe da Silva Silverio  
**Data:** 11/12/2026

---

## Conteúdo do pacote

| Pasta/arquivo | Conteúdo |
|---|---|
| `index.html` | **Site interativo / apresentação** com as quatro entregas |
| `dw_canada.pdf` | Trabalho escrito final, **83 páginas**, com a Seção 10 e o Apêndice A (evidências Oracle com prints) |
| `dw_canada.docx` | Fonte editável, compatível com Google Docs, com a Seção 10 e o Apêndice A |
| `slides/` | Apresentação HTML atual (14 seções) |
| `slides-grafos/` | Apresentação HTML específica da Entrega 4 (grafos) |
| `dashboard/consultas-analiticas.html` | Dashboard interativo das 10 consultas |
| `grafos/` | Modelo Arrows.app, Cypher/PGQL, result sets, imagens, comparação visual e justificativa |
| `etl/` | Planos Pentaho (`.kjb`/`.ktr`), `README` e `INSTRUCOES.txt` |
| `sql/` | `script_oracle.sql`, `consultas_analiticas_oracle.sql` e `verificacao_oracle.sql` |
| `evidencias/` | Pasta unificada de evidências (Oracle + planilha) |
| `docs/` e `planning/` | Documentação e plano de entregas para o site ser autocontido |
| `README.md` | Observações de pendências para o professor |
| `pendencias.md` | Registro do que foi feito e do que ainda falta |
| `pendencias_opcionais.md` | Melhorias opcionais para completar a Entrega 4 |

---

## O que foi comprovado no Oracle (Entregas 2 e 3)

- Oracle Database 21c Express Edition, schema `DW_CANADA` no PDB `XEPDB1`.
- 16 tabelas e 10 gatilhos.
- `JOB_CARGA_DW.kjb` executado completo: **17 entradas com `result=[true]`**, 0 erros, 9 min 23 s.
- Contagens: `stg_job_bank_wages` 44.376; `stg_statcan_imigracao` 38.057.281; `stg_statcan_habitacao` 2.989; fatos **13 / 130 / 468**.
- Duplicatas nas três fatos: **0**.
- Q01–Q10 executadas no Oracle, com 0 erros; prints em `evidencias/oracle/screenshots/` e no Apêndice A do PDF.

---

## Entrega 4 — Grafos

Abordagem: as perguntas atuais são majoritariamente de ranking/agregação (melhor em dashboards). Para cada uma, propusemos uma **pergunta semelhante** que explora o que o grafo faz melhor — relações, caminhos, similaridade, comunidades e ausência de aresta.

| Arquivo | Conteúdo |
|---|---|
| `grafos/modelo_grafo_arrows.json` | Modelo no formato Arrows.app |
| `grafos/modelo_grafo_arrows.png` / `.svg` | Diagrama do modelo |
| `grafos/consultas_grafos.cypher` | 10 comandos Cypher de resposta |
| `grafos/justificativa_grafos.md` | Justificativa, comparação e equivalência PGQL |
| `grafos/resultados_grafos.md` | Verdict dashboard×grafo e result sets |
| `grafos/grafo_q10_ausencia_salarial.png` | Ilustração da ausência de aresta `HAS_WAGE` |

---

## Como abrir

1. **Site/apresentação:** abrir `index.html` no navegador.
2. **Trabalho escrito:** `dw_canada.pdf`.
3. **Fonte editável:** subir `dw_canada.docx` no Google Docs. O sumário herdado deve ser atualizado no Google Docs.
4. **Slides:** abrir `slides/index.html` (navegação com ← →).
5. **Dashboard:** abrir `dashboard/consultas-analiticas.html`.
6. **Grafos:** começar por `grafos/justificativa_grafos.md`.
7. **ETL:** ler `etl/README.md` e `etl/INSTRUCOES.txt`.
8. **SQL:** executar `sql/script_oracle.sql`, `sql/verificacao_oracle.sql` e `sql/consultas_analiticas_oracle.sql`.
9. **Evidências:** começar por `evidencias/README.md`.

---

## Observações

- O dashboard e a planilha mantêm dados estáticos, mas os valores foram conferidos contra os exports Oracle (`q01.csv`…`q10.csv`).
- O PDF e o DOCX usam o sumário herdado; o corpo contém a Seção 10 e o Apêndice A, mas o sumário deve ser atualizado no Google Docs.
- Os comandos de grafo são fornecidos em Cypher (Neo4j) com equivalência PGQL; os result sets são derivados das fontes oficiais.
- O ZIP bruto de imigração (383 MB) e a extração (4,4 GB) não estão no pacote; o SHA-256 está em `evidencias/oracle/98100307.sha256`.
- Nenhuma senha de banco está incluída no pacote.
- O vídeo antigo não é usado como prova; ele mostra outro job, outra conexão e outro schema.
