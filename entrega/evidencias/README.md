# Evidências do projeto — pasta unificada

Esta pasta reúne as evidências da Entrega 3. Antes havia uma pasta em `docs/evidencias_consultas/`; a planilha foi movida para cá e a pasta antiga foi removida.

## Estrutura

```
evidence/
├── oracle/
│   ├── 01_ddl.log
│   ├── 02_contagens_antes.txt
│   ├── 03_pdi_carga_1.log
│   ├── 04_contagens_depois.txt
│   ├── 05_pdi_carga_2.log
│   ├── 06_contagens_recarga.txt
│   ├── 07_ambiente.txt
│   ├── 08_consultas_q01_q10.log
│   ├── q01.csv … q10.csv
│   ├── screenshots/q01.png … q10.png
│   ├── scripts/run_kitchen.bat, run_dims_fatos.bat, run_pan_one.bat
│   ├── 98100307.sha256
│   └── README.md
└── consultas/
    └── Resultados_Consultas_Analiticas.xlsx
```

## O que cada parte comprova

- `oracle/01_ddl.log`: criação do schema `DW_CANADA` no PDB `XEPDB1`, 0 erros.
- `oracle/02_contagens_antes.txt`: 16 tabelas zeradas antes da carga.
- `oracle/03_pdi_carga_1.log`: `JOB_CARGA_DW.kjb` completo, 17 `result=[true]`, 0 erros, 9 min 23 s.
- `oracle/04_contagens_depois.txt`: 13/130/468 nas fatos e 0 duplicatas.
- `oracle/05_pdi_carga_2.log` e `06_contagens_recarga.txt`: recarga estável.
- `oracle/07_ambiente.txt`: Oracle 21c, PDB, 16 tabelas e 10 gatilhos.
- `oracle/08_consultas_q01_q10.log`: execução de Q01–Q10, 0 erros.
- `oracle/q01.csv`…`q10.csv`: resultados exportados.
- `oracle/screenshots/q01.png`…`q10.png`: prints dos resultados Oracle usados no Apêndice A do PDF.
- `consultas/Resultados_Consultas_Analiticas.xlsx`: planilha de apresentação, com origem Oracle declarada.

## Observações

- O PDF final `docs/dw_canada.pdf` tem **81 páginas** e inclui o Apêndice A com os prints.
- O DOCX `docs/dw_canada.docx` é a fonte editável compatível com Google Docs.
- O ZIP e a extração gigante de imigração foram removidos para enxugar o workspace; o SHA-256 está em `oracle/98100307.sha256`.
- A senha do banco não está versionada.
