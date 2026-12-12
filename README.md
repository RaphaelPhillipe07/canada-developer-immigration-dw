# Data Warehouse de Oportunidades para Desenvolvedores Imigrantes no Canadá

Projeto da disciplina **Tópicos Avançados em Banco de Dados (IFAL)**. Integra dados oficiais do Statistics Canada e do Job Bank/ESDC em um Data Warehouse Oracle para comparar, entre as províncias e territórios canadenses, a remuneração de desenvolvedores de software (NOC 21232), a comunidade imigrante brasileira e a acessibilidade habitacional.

**Equipe:** Eliezir Moreira Peixoto Neto e Raphael Phillipe da Silva Silverio.

## Objetivo e Meta SMART

**Objetivo:** desenvolver um Data Warehouse em Oracle que integre dados oficiais do Statistics Canada e do Job Bank/ESDC para comparar remuneração de desenvolvedores de software, distribuição de imigrantes nascidos no Brasil e indicadores habitacionais nas províncias e territórios canadenses, apoiando a seleção de destinos compatíveis com as prioridades dos usuários.

**Hipótese:** as províncias com maiores salários para desenvolvedores de software não necessariamente apresentam o melhor equilíbrio entre remuneração, presença de comunidade brasileira e condições habitacionais.

**Meta SMART (única):** reduzir em 50%, até dezembro de 2026, o tempo médio necessário para comparar destinos canadenses — considerando remuneração, comunidade brasileira e condições habitacionais — por meio de um Data Warehouse em Oracle que integra dados oficiais do Statistics Canada e do Job Bank/ESDC.

- **S** — Comparar as 13 províncias e territórios canadenses por remuneração (NOC 21232), comunidade brasileira e acessibilidade habitacional.
- **M** — Redução de 50% no tempo médio de comparação de destinos, medido contra a linha de base do processo manual (os mesmos indicadores hoje levantados em três arquivos separados).
- **A** — Duas fontes institucionais e três conjuntos de dados, já baixados e filtrados, com modelo dimensional viável em Oracle.
- **R** — Beneficia diretamente desenvolvedores de software imigrantes que precisam escolher uma província compatível com suas prioridades.
- **T** — Até dezembro de 2026.

> **Referências temporais distintas:** imigração e habitação são do Censo 2021; salários têm referência 2023–2024. O cruzamento compara indicadores de períodos diferentes, portanto não afirma simultaneidade nem causalidade (ver “Tratamento geográfico e limitações”).

## As 10 perguntas analíticas

Definidas priorizando o **cruzamento entre fontes**: sete das dez só podem ser respondidas combinando duas ou três bases — é o que justifica o Data Warehouse. O cruzamento das perguntas 4 a 10 depende de `dim_provincia` ser dimensão conformada entre os três fatos.

| # | Pergunta | Bases |
|---|---|---|
| 1 | Quais províncias pagam os maiores salários medianos para NOC 21232? | salário |
| 2 | Onde estão os imigrantes nascidos no Brasil e em que período chegaram? | imigração |
| 3 | Onde os inquilinos mais comprometem ≥ 30% da renda com moradia? | habitação |
| 4 | Quais províncias combinam salário mediano alto e comunidade brasileira numerosa? | salário + imigração |
| 5 | A imigração brasileira de 2011–2021 concentrou-se nas províncias de maior salário mediano? | salário + imigração |
| 6 | Em quais províncias o salário é alto e a proporção de inquilinos com moradia inacessível é baixa? | salário + habitação |
| 7 | Em quais províncias a comunidade brasileira é numerosa e a moradia é menos acessível? | imigração + habitação |
| 8 | As províncias com maior presença brasileira apresentam salários e condições de moradia diferentes das de menor presença? | as três |
| 9 | Qual província oferece o melhor equilíbrio entre remuneração, comunidade e acessibilidade habitacional? | as três |
| 10 | Nas jurisdições sem salário provincial publicado, o que comunidade e moradia revelam? | as três |

## Bases de dados

| Base | Órgão / período | Onde está |
|---|---|---|
| Statistics Canada 98-10-0307-01 (imigração) | Census 2021 | extração `filtered/statcan_98100307_brazil_provinces_territories.csv`; ZIP bruto de 383 MB fora do Git |
| Job Bank / ESDC Wages (NOC 21232) | Release 2025 · referência 2023–2024 | `raw/job_bank_wages_2025.csv` + `filtered/job_bank_wages_2025_noc_21232.csv` |
| Statistics Canada 98-10-0258-01 (habitação) | Census 2021 | `raw/98100258_extracted/98100258.csv` + `filtered/statcan_98100258_housing_provinces_territories.csv` |

São duas fontes institucionais: Statistics Canada fornece os datasets de imigração e habitação; Job Bank/ESDC fornece o dataset salarial.

## Estrutura do repositório

```
├── planning/
│   └── project_plan.html           # plano das 4 entregas
├── docs/
│   ├── dw_canada.pdf               # trabalho escrito final (83 páginas, Apêndice A)
│   ├── dw_canada.docx              # fonte editável (Google Docs), com Seção 10 e Apêndice A
│   ├── slides/                     # apresentação HTML atual (14 seções)
│   ├── consultas-analiticas.html   # dashboard das consultas
│   ├── dicionario_oltp.md
│   ├── eda_oltp.md
│   ├── modelo_dimensional.md
│   ├── dicionario_dw.md
│   ├── etl_planos.md
│   ├── pendencias_entrega3_oracle.md
│   ├── pendencias_entrega4_grafos.md
│   └── figuras/
├── entrega/
│   ├── index.html                  # site interativo / apresentação das 4 entregas
│   ├── LEIA-ME.md                  # índice do pacote
│   ├── pendencias.md               # status da Entrega 4
│   ├── dw_canada.pdf / dw_canada.docx
│   ├── grafos/                     # modelo Arrows.app, Cypher/PGQL, result sets e imagens
│   ├── slides/ · dashboard/ · docs/ · planning/
│   ├── etl/ · sql/ · evidencias/
│   └── README.md
├── sql/
│   ├── script_oracle.sql           # DDL do DW
│   ├── consultas_analiticas_oracle.sql  # Q01–Q10
│   └── verificacao_oracle.sql      # contagens e duplicatas
├── etl/                            # planos PDI/Spoon e instruções
├── evidence/
│   ├── oracle/                     # DDL, carga, recarga, consultas, prints e exports
│   ├── consultas/                  # planilha de resultados
│   └── README.md
├── tools/apoio_nao_avaliado/       # scripts de reprodução, fora da avaliação
├── raw/                            # brutos versionados (ZIP de imigração fora do Git)
├── filtered/                       # extrações e filtros
├── resumo_do_projeto.txt
└── canada_provinces_brazil_software_developer_wages.csv
```

## Como executar

```bash
# Scripts de apoio não avaliáveis (EDA)
python tools/apoio_nao_avaliado/eda_oltp.py

# Abrir a página inicial (PDF + slides + dashboard) localmente
cd docs && python -m http.server 8765
# acesse http://127.0.0.1:8765/
```

> `docs/dw_canada.docx` é a fonte editável compatível com Google Docs, já com a Seção 10
> (consultas) e o Apêndice A (evidências Oracle). `docs/dw_canada.pdf` é a versão final
> publicada, com 83 páginas.
>
> O gerador antigo de DOCX foi removido para não sobrescrever a versão atual, que já
> contém a Seção 10 e o Apêndice A.

## Status das entregas

- **Entrega 1 — projeto e desenho:** concluída (slides, trabalho escrito, dicionários, EDA, modelo Star Schema e script SQL Oracle).
- **Entrega 2 — ETL:** concluída; execução Oracle registrada em `evidence/oracle/` (ver `docs/pendencias_entrega3_oracle.md`).
- **Entrega 3 — dashboards:** painéis e consultas prontos; evidências Oracle em `evidence/oracle/` (ver `docs/pendencias_entrega3_oracle.md`).
- **Entrega 4 — grafos:** concluída — modelo Arrows.app, consultas Cypher/PGQL, result sets e comparação com dashboards em `entrega/grafos/`; site interativo consolidado em `entrega/index.html` (ver `docs/pendencias_entrega4_grafos.md`).

## Evidências Oracle

- `evidence/oracle/` — DDL, carga completa, recarga, consultas Q01–Q10, exports CSV, prints e logs.
- `evidence/consultas/Resultados_Consultas_Analiticas.xlsx` — planilha de apresentação.
- `docs/dw_canada.pdf` — 83 páginas, incluindo o Apêndice A com prints das consultas.
- `sql/consultas_analiticas_oracle.sql` — as 10 consultas analíticas.
- `sql/verificacao_oracle.sql` — contagens e checagem de duplicatas.

## Observações de pendências (para o professor)

- A execução no Oracle está comprovada: schema `DW_CANADA` no PDB `XEPDB1`, `JOB_CARGA_DW.kjb` completo com 17 `result=[true]`, 0 erros, fatos 13/130/468 e 0 duplicatas.
- As consultas Q01–Q10 foram executadas no Oracle; os prints estão no **Apêndice A** do PDF (`docs/dw_canada.pdf`, 83 páginas) e em `evidence/oracle/screenshots/`.
- O DOCX `docs/dw_canada.docx` é a fonte editável compatível com Google Docs, com a Seção 10 e o Apêndice A.
- O dashboard e a planilha mantêm dados estáticos, mas os valores foram conferidos contra os exports Oracle (`q01.csv`…`q10.csv`); a origem já está declarada como Oracle.
- Ainda falta apenas o **commit/push** da branch `segunda-entrega-correcao`. O sumário do PDF/DOCX deve ser atualizado no Google Docs.
- O vídeo antigo (`PRIMEIRA NOTA`) não é usado como prova desta entrega: ele mostra outro job, outra conexão e outro schema.
- Registro completo: `docs/pendencias_entrega3_oracle.md` (Oracle) e `docs/pendencias_entrega4_grafos.md` (grafos). Pacote final: `entrega/` (site `entrega/index.html`).

## Fontes preservadas sem modificação

- `raw/job_bank_wages_2025.csv` — Job Bank/ESDC, dataset `adad580f-76b0-4502-bd05-20c125de9116`, revisão 2025-11-19.
- `raw/98100258_extracted/98100258.csv` — Statistics Canada, tabela 98-10-0258-01 (habitação), extraído do ZIP oficial.
- Tabela 98-10-0307-01 — Statistics Canada (imigração): o ZIP bruto de cerca de 383 MB não é versionado no Git. Download reproduzível: `https://www150.statcan.gc.ca/n1/en/tbl/csv/98100307-eng.zip` (extração: 14 set. 2026). Após baixar, executar `shasum -a 256 98100307-eng.zip`, registrar o resultado em `dim_fonte.ds_checksum`, descompactar e aplicar os filtros documentados para gerar a extração em `filtered/`.

## Transformações (raw → filtered)

- `filtered/statcan_98100307_brazil_provinces_territories.csv` — 13 províncias/territórios × (`Brazil`, `Total – Place of birth`), com `Age = Total - Age` e `Gender = Total - Gender`.
- `filtered/job_bank_wages_2025_all_regions_noc_21232.csv` — 86 registros de NOC 21232.
- `filtered/job_bank_wages_2025_noc_21232.csv` — 9 províncias com salário provincial publicado (CAD/hora).
- `filtered/statcan_98100258_housing_provinces_territories.csv` — 13 províncias × 9 indicadores × Censo 2021.
- `canada_provinces_brazil_software_developer_wages.csv` — left join StatCan × Job Bank por nome de província em inglês; `N/A` onde não há salário publicado.

## Tratamento geográfico e limitações

- StatCan usa DGUID (ex.: Ontário `2021A000235`); Job Bank usa códigos `prov` (ex.: `ON`) e regiões econômicas (`ER...`). O cruzamento é feito pelo **nome da província em inglês**.
- Job Bank 2025 publica salário provincial de NOC 21232 para NL, NS, NB, QC, ON, MB, SK, AB e BC. PEI só aparece como região econômica (`ER1110`); Yukon, NWT e Nunavut ficam `N/A`. Nenhum valor regional foi usado para preencher essas lacunas.
- Imigração e habitação são do Censo 2021; salários têm referência 2023–2024. Os períodos não são tratados como o mesmo ano — cada fato tem sua própria dimensão de tempo.
