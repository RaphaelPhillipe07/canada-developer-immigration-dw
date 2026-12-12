# Evidências de execução Oracle — DW_CANADA

Execução realizada em **11/12/2026**, no Oracle Database 21c Express Edition.

## Ambiente

| Item | Valor |
|---|---|
| Oracle Database | `21c Express Edition Release 21.0.0.0.0` |
| Oracle Home | `C:\app\User\product\21c\dbhomeXE` |
| Serviço | `OracleServiceXE` |
| Listener | `OracleOraDB21Home1TNSListener` na porta `1521` |
| Container/PDB | `XEPDB1` |
| Usuário do DW | `DW_CANADA` |
| PDI | Pentaho Data Integration 9.4.0.0-343 |
| JDK usado no PDI | Temurin 11.0.33.1+1 |

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `01_ddl.log` | Execução do `sql/script_oracle.sql` no PDB `XEPDB1` — 0 erros `ORA-` |
| `02_contagens_antes.txt` | Contagens das 16 tabelas antes da carga — todas `0` |
| `03_pdi_carga_1.log` | `JOB_CARGA_DW.kjb` completo — 17 entradas com `result=[true]`, 0 erros |
| `04_contagens_depois.txt` | Contagens e duplicatas após a carga |
| `05_pdi_carga_2.log` | Recarga de dimensões e fatos (idempotência) |
| `06_contagens_recarga.txt` | Contagens após a recarga — estáveis |
| `07_ambiente.txt` | Versão do Oracle, container, 16 tabelas e 10 gatilhos |
| `08_consultas_q01_q10.log` | Execução das 10 consultas analíticas — 0 erros `ORA-`/`SP2-` |
| `q01.csv` … `q10.csv` | Exports CSV dos resultados das 10 consultas |
| `screenshots/q01.png` … `q10.png` | Prints dos resultados Oracle usados no Apêndice A |
| `q_export_console.txt` | Console da exportação CSV — 0 erros |
| `98100307.sha256` | SHA-256 do ZIP oficial 98-10-0307-01 |

## Contagens finais

| Tabela | Registros |
|---|---|
| `stg_job_bank_wages` | 44.376 |
| `stg_statcan_imigracao` | 38.057.281 |
| `stg_statcan_habitacao` | 2.989 (2.990 linhas no CSV, incluindo cabeçalho) |
| `dim_provincia` | 13 |
| `dim_ocupacao` | 1 |
| `dim_tempo_salario` | 1 |
| `dim_disponibilidade_salario` | 3 |
| `dim_tempo_censo` | 1 |
| `dim_pais_nascimento` | 2 |
| `dim_periodo_imigracao` | 5 |
| `dim_tenencia` | 4 |
| `dim_indicador_habitacao` | 9 |
| `dim_fonte` | 3 |
| `fato_salario` | 13 |
| `fato_imigracao` | 130 |
| `fato_habitacao` | 468 |

Duplicatas nas três fatos: **0**.

## Consultas Q01–Q10

Resultados principais:

- Q01: British Columbia lidera com CAD 52,40/h.
- Q02: Ontario 23.120; Quebec 9.700; British Columbia 8.765.
- Q03: Ontario 38,4%; British Columbia 37,8%.
- Q04: BC, Ontario, Alberta e Quebec.
- Q05: 93,3% das chegadas de 2011–2021 nas províncias com salário ≥ CAD 45,67/h.
- Q06: Quebec, New Brunswick e Saskatchewan.
- Q07: Ontario, Manitoba, Alberta e British Columbia.
- Q08: grupo 1 mediana CAD 48,08/h / 34,0%; grupo 2 CAD 44,71/h / 32,5%.
- Q09: Quebec 61,1; Ontario 54,2.
- Q10: PEI com referência regional ER1110; Yukon, NWT e Nunavut sem salário provincial.

## Observações técnicas

- O `JOB_CARGA_DW.kjb` foi ajustado ao formato do PDI 9.4 (`<hops>`, parâmetros propagados e `InsertUpdate`/`DBLookup` no formato novo).
- O `sql/script_oracle.sql` foi ajustado para tablespace de 2 GB com autoextend até 20 GB e `dim_tenencia.ds_tenencia VARCHAR2(120)`.
- O serviço do PDB é `XEPDB1`; no PDI, o campo database usa `/XEPDB1` para conexão por service name.
- A senha não está registrada neste README; o arquivo local de senha fica fora do repositório.
- Para enxugar o workspace, o ZIP `raw/98100307-eng.zip` (383 MB) e a extração `raw/98100307_extracted/` (4,4 GB) foram removidos após a carga. O SHA-256 do ZIP está em `98100307.sha256`; para reproduzir, baixe novamente de `https://www150.statcan.gc.ca/n1/en/tbl/csv/98100307-eng.zip`.
