# Entrega 3 — Data Warehouse do Canadá

Pacote final da Entrega 3 (TABD/IFAL), reunindo trabalho escrito, apresentação, dashboard, ETL, SQL e evidências de execução no Oracle.

**Equipe:** Eliezir Moreira Peixoto Neto e Raphael Phillipe da Silva Silverio  
**Data:** 11/12/2026

---

## Conteúdo do pacote

| Pasta/arquivo | Conteúdo |
|---|---|
| `dw_canada.pdf` | Trabalho escrito final, **81 páginas**, com a Seção 10 (consultas) e o Apêndice A (evidências Oracle com prints) |
| `dw_canada.docx` | Fonte editável, compatível com Google Docs, com a Seção 10 e o Apêndice A |
| `slides/` | Apresentação HTML atual (14 seções) |
| `dashboard/consultas-analiticas.html` | Dashboard interativo das 10 consultas |
| `etl/` | Planos Pentaho (`.kjb`/`.ktr`), `README` e `INSTRUCOES.txt` |
| `sql/` | `script_oracle.sql`, `consultas_analiticas_oracle.sql` e `verificacao_oracle.sql` |
| `evidencias/` | Pasta unificada de evidências (Oracle + planilha) |
| `pendencias.md` | Registro do que foi feito e do que ainda falta |

---

## O que foi comprovado no Oracle

- Oracle Database 21c Express Edition, schema `DW_CANADA` no PDB `XEPDB1`.
- 16 tabelas e 10 gatilhos.
- `JOB_CARGA_DW.kjb` executado completo: **17 entradas com `result=[true]`**, 0 erros, 9 min 23 s.
- Contagens: `stg_job_bank_wages` 44.376; `stg_statcan_imigracao` 38.057.281; `stg_statcan_habitacao` 2.989; fatos **13 / 130 / 468**.
- Duplicatas nas três fatos: **0**.
- Recarga de dimensões/fatos com contagens estáveis.
- Q01–Q10 executadas no Oracle, com 0 erros; prints em `evidencias/oracle/screenshots/` e no Apêndice A do PDF.

---

## Como abrir

1. **Trabalho escrito:** `dw_canada.pdf`.
2. **Fonte editável:** subir `dw_canada.docx` no Google Docs. O sumário herdado deve ser atualizado no Google Docs.
3. **Apresentação:** abrir `slides/index.html` no navegador (navegação com ← →).
4. **Dashboard:** abrir `dashboard/consultas-analiticas.html` no navegador.
5. **ETL:** ler `etl/README.md` e `etl/INSTRUCOES.txt`; abrir `etl/JOB_CARGA_DW.kjb` no Pentaho 9.4.
6. **SQL:** executar `sql/script_oracle.sql`, `sql/verificacao_oracle.sql` e `sql/consultas_analiticas_oracle.sql`.
7. **Evidências:** começar por `evidencias/README.md`.

---

## Observações

- O dashboard e a planilha mantêm dados estáticos, mas os valores foram conferidos contra os exports Oracle (`q01.csv`…`q10.csv`).
- O PDF e o DOCX ainda usam o sumário herdado; o corpo contém a Seção 10 e o Apêndice A, mas o sumário deve ser atualizado no Google Docs.
- O ZIP bruto de imigração (383 MB) e a extração (4,4 GB) não estão no pacote; o SHA-256 está em `evidencias/oracle/98100307.sha256`.
- Nenhuma senha de banco está incluída no pacote.
- O vídeo antigo não é usado como prova desta entrega; ele mostra outro job, outra conexão e outro schema.
