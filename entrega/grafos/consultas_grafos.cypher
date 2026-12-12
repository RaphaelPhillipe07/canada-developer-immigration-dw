// =====================================================================
// ENTREGA 4 — GRAFOS (Neo4j / Cypher)
// Modelo: grafo de propriedades com nós agregados por província.
// As respostas a seguir são as "perguntas alternativas" que exploram
// relações e ausência de relações (ver justificativa_grafos.md).
// =====================================================================

// ---------------------------------------------------------------------
// 0. CARGA DO MODELO (dados derivados das fontes oficiais)
// ---------------------------------------------------------------------
CREATE (o:Occupation {noc: 'NOC_21232', name: 'Software developers and programmers'});
CREATE (c:Country {name: 'Brazil'});
CREATE (pr2011:Period {code: '2011-2021', label: 'Chegada 2011 a 2021'});

// Províncias com salário provincial publicado (fato_salario)
MERGE (bc:Province {dguid:'2021A000259', name:'British Columbia', code:'BC'})
MERGE (on:Province {dguid:'2021A000235', name:'Ontario', code:'ON'})
MERGE (ab:Province {dguid:'2021A000248', name:'Alberta', code:'AB'})
MERGE (qc:Province {dguid:'2021A000224', name:'Quebec', code:'QC'})
MERGE (sk:Province {dguid:'2021A000247', name:'Saskatchewan', code:'SK'})
MERGE (nb:Province {dguid:'2021A000213', name:'New Brunswick', code:'NB'})
MERGE (nl:Province {dguid:'2021A000210', name:'Newfoundland and Labrador', code:'NL'})
MERGE (mb:Province {dguid:'2021A000246', name:'Manitoba', code:'MB'})
MERGE (ns:Province {dguid:'2021A000212', name:'Nova Scotia', code:'NS'})
MERGE (pei:Province {dguid:'2021A000211', name:'Prince Edward Island', code:'PEI'})
MERGE (yk:Province {dguid:'2021A000260', name:'Yukon', code:'YK'})
MERGE (nwt:Province {dguid:'2021A000261', name:'Northwest Territories', code:'NWT'})
MERGE (nu:Province {dguid:'2021A000262', name:'Nunavut', code:'NU'})

// Salários (median, CAD/h)
MERGE (bc)-[:HAS_WAGE {median: 52.40, reference_period: '2023-2024'}]->(o);
MERGE (on)-[:HAS_WAGE {median: 48.08, reference_period: '2023-2024'}]->(o);
MERGE (ab)-[:HAS_WAGE {median: 48.08, reference_period: '2023-2024'}]->(o);
MERGE (sk)-[:HAS_WAGE {median: 48.07, reference_period: '2023-2024'}]->(o);
MERGE (nb)-[:HAS_WAGE {median: 45.67, reference_period: '2023-2024'}]->(o);
MERGE (qc)-[:HAS_WAGE {median: 45.67, reference_period: '2023-2024'}]->(o);
MERGE (nl)-[:HAS_WAGE {median: 43.75, reference_period: '2023-2024'}]->(o);
MERGE (mb)-[:HAS_WAGE {median: 41.03, reference_period: '2023-2024'}]->(o);
MERGE (ns)-[:HAS_WAGE {median: 40.87, reference_period: '2023-2024'}]->(o);

// Comunidade brasileira (Censo 2021)
MERGE (on)-[:HAS_COMMUNITY {count: 23120, census_year: 2021}]->(c);
MERGE (qc)-[:HAS_COMMUNITY {count: 9700,  census_year: 2021}]->(c);
MERGE (bc)-[:HAS_COMMUNITY {count: 8765,  census_year: 2021}]->(c);
MERGE (ab)-[:HAS_COMMUNITY {count: 3800,  census_year: 2021}]->(c);
MERGE (mb)-[:HAS_COMMUNITY {count: 1810,  census_year: 2021}]->(c);

// Chegadas 2011-2021
MERGE (on)-[:ARRIVED_IN {period: '2011-2021', count: 12070}]->(c);
MERGE (bc)-[:ARRIVED_IN {period: '2011-2021', count: 6065}]->(c);
MERGE (qc)-[:ARRIVED_IN {period: '2011-2021', count: 5285}]->(c);
MERGE (ab)-[:ARRIVED_IN {period: '2011-2021', count: 1985}]->(c);
MERGE (mb)-[:ARRIVED_IN {period: '2011-2021', count: 1495}]->(c);
MERGE (ns)-[:ARRIVED_IN {period: '2011-2021', count: 305}]->(c);
MERGE (sk)-[:ARRIVED_IN {period: '2011-2021', count: 220}]->(c);
MERGE (nb)-[:ARRIVED_IN {period: '2011-2021', count: 205}]->(c);
MERGE (pei)-[:ARRIVED_IN {period: '2011-2021', count: 60}]->(c);
MERGE (nl)-[:ARRIVED_IN {period: '2011-2021', count: 50}]->(c);

// Período concentra chegadas (CONCENTRATES)
MERGE (pr2011)-[:CONCENTRATES {count: 12070}]->(on);
MERGE (pr2011)-[:CONCENTRATES {count: 6065}]->(bc);
MERGE (pr2011)-[:CONCENTRATES {count: 5285}]->(qc);
MERGE (pr2011)-[:CONCENTRATES {count: 1985}]->(ab);
MERGE (pr2011)-[:CONCENTRATES {count: 1495}]->(mb);

// Indicador habitacional (inquilinos em moradia inacessível, Censo 2021)
MERGE (h: HousingIndicator {code:'PCT_UNAFFORDABLE', label:'Percent of households in unaffordable housing'});
MERGE (on)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 38.4}]->(h);
MERGE (bc)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 37.8}]->(h);
MERGE (ns)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 34.7}]->(h);
MERGE (ab)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 34.0}]->(h);
MERGE (mb)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 33.5}]->(h);
MERGE (sk)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 33.1}]->(h);
MERGE (nl)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 32.5}]->(h);
MERGE (pei)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 30.2}]->(h);
MERGE (nb)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 28.0}]->(h);
MERGE (qc)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 25.2}]->(h);
MERGE (yk)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 24.9}]->(h);
MERGE (nwt)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 15.6}]->(h);
MERGE (nu)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value: 5.2}]->(h);

// Fontes (SOURCED_FROM)
MERGE (s_job: Source {code:'JOB_BANK_2025', name:'Job Bank/ESDC Wages'});
MERGE (s_imm: Source {code:'STATCAN_0307', name:'Statistics Canada 98-10-0307-01'});
MERGE (s_hous: Source {code:'STATCAN_0258', name:'Statistics Canada 98-10-0258-01'});
MERGE (s_job)-[:SOURCED_FROM]->(o);
MERGE (s_imm)-[:SOURCED_FROM]->(c);
MERGE (s_hous)-[:SOURCED_FROM]->(h);

// Similaridade (SIMILAR_TO) — pares com mesma faixa salarial ou habitacional
MERGE (ab)-[:SIMILAR_TO {metric:'salary'}]->(on);
MERGE (on)-[:SIMILAR_TO {metric:'salary'}]->(ab);
MERGE (nb)-[:SIMILAR_TO {metric:'salary'}]->(qc);
MERGE (qc)-[:SIMILAR_TO {metric:'salary'}]->(nb);
MERGE (mb)-[:SIMILAR_TO {metric:'housing'}]->(sk);
MERGE (sk)-[:SIMILAR_TO {metric:'housing'}]->(mb);

// ---------------------------------------------------------------------
// Q1' — Províncias com a mesma faixa salarial (similaridade)
// ---------------------------------------------------------------------
MATCH (a:Province)-[wa:HAS_WAGE]->(:Occupation)
MATCH (b:Province)-[wb:HAS_WAGE]->(:Occupation)
WHERE a <> b
  AND abs(wa.median - wb.median) <= 0.01
RETURN a.name AS provincia, b.name AS provincia_similar, wa.median AS mediana
ORDER BY a.name;

// ---------------------------------------------------------------------
// Q2' — Caminho Brasil → período → província (maior volume)
// ---------------------------------------------------------------------
MATCH (c:Country {name:'Brazil'})<-[r:ARRIVED_IN]-(p:Province)
WHERE r.period = '2011-2021'
RETURN p.name AS provincia, r.count AS chegadas_2011_2021
ORDER BY r.count DESC;

// ---------------------------------------------------------------------
// Q3' — Províncias ligadas por moradia inacessível semelhante
// ---------------------------------------------------------------------
MATCH (a:Province)-[ha:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing'}]->(:HousingIndicator)
MATCH (b:Province)-[hb:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing'}]->(:HousingIndicator)
WHERE a <> b
  AND abs(ha.value - hb.value) <= 0.5
RETURN a.name AS provincia, b.name AS provincia_similar, ha.value AS inacessibilidade
ORDER BY a.name;

// ---------------------------------------------------------------------
// Q4' — Salário alto E comunidade numerosa no mesmo nó
// ---------------------------------------------------------------------
MATCH (p:Province)-[w:HAS_WAGE]->(:Occupation)
MATCH (p)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
WHERE w.median >= 45.67 AND cm.count >= 1122.5
RETURN p.name AS provincia, w.median AS salario_mediano, cm.count AS brasileiros
ORDER BY w.median DESC, cm.count DESC;

// ---------------------------------------------------------------------
// Q5' — Caminho chegada recente → província de salário alto
// ---------------------------------------------------------------------
MATCH (c:Country {name:'Brazil'})<-[r:ARRIVED_IN]-(p:Province)-[w:HAS_WAGE]->(:Occupation)
WHERE r.period = '2011-2021' AND w.median >= 45.67
RETURN p.name AS provincia, r.count AS chegadas, w.median AS salario
ORDER BY r.count DESC;

// ---------------------------------------------------------------------
// Q6' — Salário alto E moradia acessível no mesmo nó
// ---------------------------------------------------------------------
MATCH (p:Province)-[w:HAS_WAGE]->(:Occupation)
MATCH (p)-[h:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing'}]->(:HousingIndicator)
WHERE w.median >= 45.67 AND h.value <= 33.30
RETURN p.name AS provincia, w.median AS salario, h.value AS inacessibilidade
ORDER BY h.value;

// ---------------------------------------------------------------------
// Q7' — Comunidade numerosa E moradia inacessível no mesmo nó
// ---------------------------------------------------------------------
MATCH (p:Province)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
MATCH (p)-[h:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing'}]->(:HousingIndicator)
WHERE cm.count >= 1122.5 AND h.value >= 33.30
RETURN p.name AS provincia, cm.count AS brasileiros, h.value AS inacessibilidade
ORDER BY cm.count DESC;

// ---------------------------------------------------------------------
// Q8' — Comunidades por presença brasileira (alta vs baixa)
// ---------------------------------------------------------------------
MATCH (p:Province)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
WITH p, cm.count AS n_brasileiros, CASE WHEN cm.count >= 1122.5 THEN 'ALTA' ELSE 'BAIXA' END AS grupo
RETURN grupo, collect(p.name) AS provincias, size(collect(p.name)) AS quantidade
ORDER BY grupo DESC;

// ---------------------------------------------------------------------
// Q9' — Hub central (nó com mais arestas dos três perfis)
// ---------------------------------------------------------------------
MATCH (p:Province)-[r]->()
WITH p, count(r) AS grau, count(DISTINCT type(r)) AS tipos
RETURN p.name AS provincia, grau, tipos
ORDER BY tipos DESC, grau DESC;

// ---------------------------------------------------------------------
// Q10' — Ausência de salário provincial (sem aresta HAS_WAGE)
// ---------------------------------------------------------------------
MATCH (p:Province)
WHERE NOT EXISTS { (p)-[:HAS_WAGE]->(:Occupation) }
OPTIONAL MATCH (p)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
OPTIONAL MATCH (p)-[h:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing'}]->(:HousingIndicator)
RETURN p.name AS provincia, cm.count AS brasileiros, h.value AS inacessibilidade
ORDER BY cm.count DESC;
