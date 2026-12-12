# Entrega 4 — Grafos: status

> **Atualizado em:** 11/12/2026
> **Branch:** `entrega-grafos`

## O que foi feito

### Grafos

- **Modelo Arrows.app:** `entrega/grafos/modelo_grafo_arrows.json`
- **Imagem do modelo:** `entrega/grafos/modelo_grafo_arrows.png` e `.svg`
- **Comandos de resposta:** `entrega/grafos/consultas_grafos.cypher` (Neo4j/Cypher)
- **Equivalência Oracle PGQL:** seção 5 de `entrega/grafos/justificativa_grafos.md`
- **Result sets:** `entrega/grafos/resultados_grafos.md`
- **Justificativa:** `entrega/grafos/justificativa_grafos.md`
- **Grafo ilustrativo da Q10′:** `entrega/grafos/grafo_q10_ausencia_salarial.png`

### Abordagem adotada

As 10 perguntas atuais são, em sua maioria, de **ranking e agregação** — mais adequadas a dashboards. Por isso, para cada pergunta original foi proposta uma **pergunta semelhante** que explora o que o grafo faz melhor:

- relações e caminhos (Q2′, Q5′);
- conjunção de perfis no mesmo nó (Q4′, Q6′, Q7′);
- agrupamento/comunidades (Q8′);
- centralidade/hub (Q9′);
- **ausência de aresta** (Q10′).

A comparação detalhada está em `entrega/grafos/resultados_grafos.md`.

### Site interativo

Criado `entrega/index.html`, servindo como apresentação e índice consolidado das quatro entregas:

- Visão geral com métricas e linha do tempo.
- Seções por entrega (projeto, ETL, dashboards, grafos).
- Processo e fundamentação.
- Evidências Oracle.

O site é autocontido no pacote `/entrega` (links relativos para `docs/`, `planning/`, `README.md`, slides, dashboard, SQL, ETL, evidências e grafos).

## O que falta

- **Commit/push** da branch `entrega-grafos`.
- Opcional: executar as consultas Cypher em um Neo4j real e substituir os result sets por capturas da ferramenta (guia em `entrega/grafos/NEO4J.md`).
- Opcional: executar o modelo em Oracle PGQL, caso o ambiente tenha a opção de grafo habilitada (`entrega/grafos/consultas_grafos.pgql`).
- Opcional: fazer o merge na `main` para publicar o site no GitHub Pages.

As pendências opcionais estão detalhadas e acompanhadas em `docs/pendencias_opcionais_entrega4.md` (cópia em `entrega/pendencias_opcionais.md`).

## Arquivos do pacote

- `entrega/index.html` — site/apresentação.
- `entrega/grafos/` — modelo, queries, resultados e imagens.
- `entrega/LEIA-ME.md` — índice do pacote.
- `entrega/dw_canada.pdf` e `entrega/dw_canada.docx` — trabalho escrito (83 páginas, com Apêndice A).
- `entrega/slides/`, `entrega/dashboard/`, `entrega/etl/`, `entrega/sql/`, `entrega/evidencias/`.
