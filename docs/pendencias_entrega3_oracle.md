# Pendências da Entrega 3 — status atual

> **Atualizado em:** 11/12/2026  
> **Disciplina:** Tópicos Avançados em Banco de Dados (TABD) — IFAL  
> **Projeto:** Data Warehouse de Oportunidades para Desenvolvedores Imigrantes no Canadá

---

## 1. Resumo

A pendência principal do professor — **“Origem do resultado: CSV; nenhuma execução no Oracle comprovada”** — foi sanada.

O Oracle Database 21c Express Edition está instalado e rodando, o schema `DW_CANADA` foi criado no PDB `XEPDB1`, o ETL do Pentaho foi executado de ponta a ponta, as 10 consultas foram executadas no Oracle e as evidências foram anexadas ao trabalho escrito.

**Situação:** tecnicamente concluído. Falta apenas **commit/push** da branch. Os prints dos resultados já foram gerados e anexados ao PDF.

---

## 2. O que foi feito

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

Ajustes técnicos necessários:

- `JOB_CARGA_DW.kjb`: hops no formato `<hops>` do PDI 9 e parâmetros propagados.
- `InsertUpdate` e `DBLookup`: convertidos para o formato do PDI 9.
- Conexão: `database=/XEPDB1` (service name do PDB).
- `TR_FATO_IMIGRACAO` e `TR_FATO_HABITACAO`: filtros antes do `UNPIVOT` e aliases `u.*`.
- `TR_FATO_SALARIO`: `TO_NUMBER(..., '999999.99')` para NLS com decimal vírgula.
- `TR_FATO_HABITACAO`: `TO_NUMBER(..., '999999999.99')`.
- `sql/script_oracle.sql`: tablespace de 2 GB com autoextend até 20 GB; `dim_tenencia.ds_tenencia VARCHAR2(120)`; removidos o `GRANT CREATE INDEX` inválido e os INSERTs de demonstração.

### 2.3 Carga e consultas

| Tabela | Registros |
|---|---|
| `stg_job_bank_wages` | 44.376 |
| `stg_statcan_imigracao` | 38.057.281 |
| `stg_statcan_habitacao` | 2.989 (2.990 linhas no CSV, incluindo cabeçalho) |
| `fato_salario` | 13 |
| `fato_imigracao` | 130 |
| `fato_habitacao` | 468 |

Dimensões: 13 / 1 / 1 / 3 / 1 / 2 / 5 / 4 / 9 / 3.  
Duplicatas nas três fatos: **0**.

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

### 2.4 Trabalho escrito e apresentação

| Item | Situação |
|---|---|
| `docs/dw_canada.pdf` | 83 páginas, com Seção 10 e Apêndice A de evidências |
| `docs/dw_canada.docx` | Atualizado, compatível com Google Docs, com Seção 10 e Apêndice A |
| `docs/guia_entrega_dw_canada.docx` | Removido |
| `docs/slides/` | Deck atual com 14 seções; deck antigo removido |
| `docs/index.html` | Links para PDF, slides e dashboard; 83 páginas / 14 slides |
| `docs/consultas-analiticas.html` | Fonte dos resultados atualizada para Q01–Q10 no Oracle |
| `evidence/consultas/Resultados_Consultas_Analiticas.xlsx` | Texto de origem atualizado para Oracle |
| `evidence/oracle/` | DDL, carga, recarga, consultas e exports CSV |

---

## 3. Evidências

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
| `README.md` | Resumo do ambiente e das contagens |

---

## 4. O que falta

1. **Commit e push** da branch `segunda-entrega-correcao`.  
   Nada foi commitado ainda; o working tree contém todas as alterações.
2. **Prints:** já gerados em `evidence/oracle/screenshots/q01.png`…`q10.png` e anexados ao Apêndice A do PDF. Capturas adicionais do SQL Developer são opcionais.
3. **Opcional:** alimentar o dashboard e a planilha diretamente com `q01.csv`…`q10.csv`; hoje os dados estáticos conferem com o Oracle, mas não são lidos em tempo real.
4. **Sumário do PDF/DOCX:** o corpo do documento tem a Seção 10 e o Apêndice A, mas o sumário herdado ainda não lista esses itens. Atualize o sumário no Google Docs antes de exportar novamente.
5. **Segurança:** a senha em texto claro foi redigida do PDF. Os arquivos ETL estão com a senha em branco e o `sql/script_oracle.sql` usa `&DW_PASSWORD`.
6. **DDL no PDF:** o anexo DDL do PDF herdado ainda é a versão antiga (`SIZE 200M`, `GRANT CREATE INDEX`, INSERTs de demonstração). O DOCX e o `sql/script_oracle.sql` estão atualizados; ao reexportar o PDF pelo Google Docs, use o DOCX atual.
7. **Sumário:** o sumário do PDF/DOCX é estático e ainda não lista a Seção 10/Apêndice A; atualize no Google Docs.

---

## 5. Reprodução rápida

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
- A senha do SYS foi validada; a senha do `DW_CANADA` fica em arquivo local fora do repositório.

---

## 6. Enxugamento feito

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

O deck atual foi movido para `docs/slides/`. O `raw/` caiu de ~4,8 GB para **18 MB**.

---

## 7. Checklist

- [x] Oracle XE instalado e schema criado no PDB `XEPDB1`
- [x] 16 tabelas e 10 gatilhos
- [x] `JOB_CARGA_DW.kjb` completo com 17 `result=[true]`
- [x] Contagens 13/130/468 e 0 duplicatas
- [x] Recarga estável
- [x] Q01–Q10 executadas no Oracle
- [x] CSVs `q01`…`q10` exportados
- [x] Apêndice A no PDF (83 páginas)
- [x] DOCX atualizado com Seção 10 e Apêndice A
- [x] Guia antigo removido
- [x] Deck atual em `docs/slides/`
- [x] Index com PDF, slides e dashboard
- [x] Evidências em `evidence/oracle/`
- [ ] Commit/push da branch
- [ ] Prints reais das consultas (opcional)
- [ ] Atualizar sumário do PDF/DOCX no Google Docs
