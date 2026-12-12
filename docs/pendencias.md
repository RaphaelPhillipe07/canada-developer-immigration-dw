# Pendências e status — DW Canadá

> **Atualizado em:** 11/12/2026
> **Disciplina:** Tópicos Avançados em Banco de Dados (TABD) — IFAL
> **Projeto:** Data Warehouse de Oportunidades para Desenvolvedores Imigrantes no Canadá
> **Branch:** `entrega-grafos`

Este arquivo consolida o status das Entregas 3 e 4 e o guia de reprodução do Oracle. As pendências **opcionais** estão na seção final.

---

## 1. Resumo

A pendência principal do professor — **“Origem do resultado: CSV; nenhuma execução no Oracle comprovada”** — foi sanada. O Oracle Database 21c Express Edition está instalado, o schema `DW_CANADA` foi criado no PDB `XEPDB1`, o ETL do Pentaho foi executado de ponta a ponta, as 10 consultas foram executadas no Oracle e as evidências foram anexadas ao trabalho escrito.

As quatro entregas estão tecnicamente concluídas. Falta apenas **commit/push** da branch (já feito nesta branch) e, opcionalmente, o **merge** na `main` para o GitHub Pages publicar o site.

---

## 2. Entrega 3 — Oracle (execução comprovada)

### 2.1 Oracle e schema

| Item | Situação |
|---|---|
| Oracle Database 21c Express Edition | Instalado em `C:\app\User\product\21c\dbhomeXE` |
| Serviço `OracleServiceXE` | RUNNING |
| Listener | `OracleOraDB21Home1TNSListener` na porta `1521` |
| Container/PDB | `XEPDB1` |
| Schema | `DW_CANADA` |
| Tabelas | 16 (`STG_*`, `DIM_*`, `FATO_*`) |
| Gatilhos | 10 `TRG_DIM_*` — ENABLED |
| DDL | `sql/script_oracle.sql`, executado com 0 erros `ORA-` |

### 2.2 ETL

| Item | Situação |
|---|---|
| PDI | Pentaho Data Integration 9.4.0.0-343 |
| JDK | Temurin 11.0.33.1+1 |
| Job | `JOB_CARGA_DW.kjb` completo |
| Resultado | 17 entradas com `result=[true]` (16 transformations + SUCCESS) |
| Erros | 0 `ORA-` / 0 `ERROR` |
| Duração | 9 min 23 s |
| Recarga | Dimensões/fatos reexecutados com contagens estáveis |

Ajustes técnicos necessários: hops no formato `<hops>` do PDI 9 e parâmetros propagados; `InsertUpdate`/`DBLookup` convertidos para o PDI 9; conexão `database=/XEPDB1`; filtros antes do `UNPIVOT` com aliases `u.*`; `TO_NUMBER(..., '999999.99')` para NLS com decimal vírgula; tablespace de 2 GB com autoextend até 20 GB; removidos o `GRANT CREATE INDEX` inválido e os INSERTs de demonstração.

### 2.3 Carga e consultas

| Tabela | Registros |
|---|---|
| `stg_job_bank_wages` | 44.376 |
| `stg_statcan_imigracao` | 38.057.281 |
| `stg_statcan_habitacao` | 2.989 |
| `fato_salario` | 13 |
| `fato_imigracao` | 130 |
| `fato_habitacao` | 468 |

Dimensões: 13 / 1 / 1 / 3 / 1 / 2 / 5 / 4 / 9 / 3. Duplicatas nas três fatos: **0**.

As 10 consultas foram executadas com sucesso:

| Consulta | Resultado principal |
|---|---|
| Q01 | British Columbia: CAD 52,40/h |
| Q02 | Ontario 23.120; Quebec 9.700; BC 8.765 |
| Q03 | Ontario 38,4%; BC 37,8% |
| Q04 | BC, Ontario, Alberta e Quebec |
| Q05 | 93,3% das chegadas de 2011–2021 (25.830/27.680) |
| Q06 | Quebec, New Brunswick e Saskatchewan |
| Q07 | Ontario, Manitoba, Alberta e BC |
| Q08 | 48,08/h e 34,0% vs 44,71/h e 32,5% |
| Q09 | Quebec 61,1; Ontario 54,2 |
| Q10 | PEI (ER1110); YK/NWT/NU sem salário provincial |

### 2.4 Evidências

Todos os arquivos estão em `evidence/oracle/`:

| Arquivo | Conteúdo |
|---|---|
| `01_ddl.log` | DDL no PDB — 0 erros |
| `02_contagens_antes.txt` | 16 tabelas zeradas |
| `03_pdi_carga_1.log` | Job completo — 17 `result=[true]`, 0 erros |
| `04_contagens_depois.txt` | Contagens e duplicatas |
| `05_pdi_carga_2.log` | Recarga de dimensões/fatos |
| `06_contagens_recarga.txt` | Contagens estáveis |
| `07_ambiente.txt` | Versão, tabelas e gatilhos |
| `08_consultas_q01_q10.log` | Q01–Q10 — 0 erros |
| `q01.csv` … `q10.csv` | Exports CSV das consultas |
| `screenshots/q01.png` … `q10.png` | Prints dos resultados Oracle usados no Apêndice A |
| `98100307.sha256` | SHA-256 do ZIP de imigração |

---

## 3. Entrega 4 — Grafos

### 3.1 O que foi feito

- **Modelo Arrows.app:** `docs/grafos/modelo_grafo_arrows.json` (formato canônico, com `position`/`style`).
- **Imagem do modelo:** `docs/grafos/modelo_grafo_arrows.png` e `.svg`.
- **Comandos de resposta:** `docs/grafos/consultas_grafos.cypher` (Neo4j/Cypher), statements autocontidos, **executados no Neo4j 5.20** — result sets reais em `docs/grafos/neo4j_execucao.txt`.
- **Equivalência Oracle PGQL:** `docs/grafos/consultas_grafos.pgql` (`CREATE PROPERTY GRAPH` + Q01′–Q10′). Bloqueio documentado em `docs/grafos/PGQL.md`: o Oracle XE 21c não inclui Graph Server/Property Graph (exige Oracle 23ai ou Graph Server).
- **Result sets e comparação:** `docs/grafos/resultados_grafos.md`.
- **Justificativa e adequação:** `docs/grafos/justificativa_grafos.md`.
- **Comparação visual dashboard×grafo:** `docs/grafos/comparacao_visual.html` (Q04, Q06, Q07, Q08 e Q10).
- **Imagens:** `grafo_q04_perfis.png`, `grafo_q08_comunidades.png`, `grafo_q09_hub.png`, `grafo_q10_ausencia_salarial.png` e refinadas Q06/Q07.

### 3.2 Abordagem adotada

As 10 perguntas atuais são, em sua maioria, de **ranking e agregação** — mais adequadas a dashboards. Para cada pergunta original foi proposta uma **pergunta semelhante** que explora o que o grafo faz melhor: relações e caminhos (Q2′, Q5′); conjunção de perfis no mesmo nó (Q4′, Q6′, Q7′); agrupamento/comunidades (Q8′); centralidade/hub (Q9′); **ausência de aresta** (Q10′).

### 3.3 Site interativo

`docs/index.html` é o **site único** — apresentação + evolução do projeto por entrega + processo + evidências, com os destaques da Entrega 4 embutidos. O dashboard (`docs/consultas-analiticas.html`), o deck de slides (`docs/slides/`), o PDF (`docs/dw_canada.pdf`), o SQL, o ETL e as evidências são ligados por links.

---

## 4. O que falta

1. **Merge na `main`** — pendente de merge para o GitHub Pages publicar o site (o site já está pronto em `docs/index.html` na branch).
2. **Sumário do PDF/DOCX:** o corpo do documento tem a Seção 11 e os apêndices A/B, mas o sumário herdado é estático. Atualize no Google Docs antes de reexportar.
3. **DDL no PDF:** o anexo DDL do PDF herdado pode ainda ser a versão antiga; o DOCX e o `sql/script_oracle.sql` estão atualizados. Ao reexportar pelo Google Docs, use o DOCX atual.
4. **Segurança:** a senha em texto claro foi redigida do PDF; os arquivos ETL estão com a senha em branco e o `sql/script_oracle.sql` usa `&DW_PASSWORD`.

---

## 5. Reprodução rápida (Oracle)

```bash
# 1. Oracle: schema e DDL
sqlplus sys/<senha_sys>@//localhost:1521/XEPDB1 as sysdba
SQL> @sql/script_oracle.sql

# 2. ETL (PDI 9.4)
kitchen.bat -file=etl/JOB_CARGA_DW.kjb -level=Detailed

# 3. Contagens e duplicatas
sqlplus DW_CANADA/<senha_dw>@//localhost:1521/XEPDB1 @sql/verificacao_oracle.sql

# 4. Consultas Q01–Q10
sqlplus DW_CANADA/<senha_dw>@//localhost:1521/XEPDB1 @sql/consultas_analiticas_oracle.sql
```

Observações:

- O PDB é `XEPDB1`; no PDI, o campo database usa `/XEPDB1`.
- O job está com `RAW_DIR` e `IMIGRACAO_CSV` absolutos no arquivo local; ajuste se mudar de máquina.
- O ZIP de imigração foi removido para enxugar o workspace; baixe novamente de `https://www150.statcan.gc.ca/n1/en/tbl/csv/98100307-eng.zip` e confira o SHA-256 em `evidence/oracle/98100307.sha256`.

---

## 6. Pendências opcionais (Entrega 4)

Melhorias **opcionais** — nada bloqueia a entrega atual.

### Prioridade alta

1. **Reexportar o PDF** a partir do DOCX atualizado no Google Docs para o sumário ficar sincronizado (o PDF atual já tem 83 páginas com Apêndice B).
2. **Validar o modelo no Arrows.app** — importar `docs/grafos/modelo_grafo_arrows.json` e salvar um screenshot (validação visual pendente).
3. **Executar as consultas em um Neo4j real** — já **feito** nesta branch: `docs/grafos/neo4j_execucao.txt` (guia em `docs/grafos/NEO4J.md`).

### Prioridade média

4. **PGQL executável** — `docs/grafos/consultas_grafos.pgql` criado; bloqueio documentado em `docs/grafos/PGQL.md` (Oracle XE 21c sem Graph Server).
5. **Mais visualizações** — imagens de Q04′, Q06′, Q07′, Q08′, Q09′ e Q10′ geradas.
6. **Arestas completas** — `SIMILAR_TO`, `ARRIVED_IN`, `HAS_HOUSING`, `SOURCED_FROM` e `CONCENTRATES` populadas no Cypher.

### Prioridade baixa

7. **Publicar no GitHub Pages** — merge na `main` (pendente).
8. **Comparação visual** — `docs/grafos/comparacao_visual.html` criada.
9. **Revisão de consistência** — propriedades (`median`, `count`, `value`), thresholds (45,67; 1.122,5; 33,30) e links conferidos.

---

## 7. Enxugamento feito

| Removido | Impacto |
|---|---|
| `raw/98100307_extracted/` | 4,4 GB |
| `raw/98100307-eng.zip` | 383 MB |
| `docs/evidencias_consultas/Evidencias_Consultas_Analiticas.pdf` | 5 MB |
| `docs/presentation/` (deck antigo) | 360 KB |
| `docs/figuras/fig_*.png` não referenciadas | ~245 KB |
| `tools/apoio_nao_avaliado/__pycache__/` | 108 KB |
| `docs/guia_entrega_dw_canada.docx` | 44 KB |
| geradores antigos de DOCX/ETL/guia | ~123 KB |

O deck atual está em `docs/slides/`. O `raw/` caiu de ~4,8 GB para **18 MB**.
