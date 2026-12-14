// =====================================================================
// ENTREGA 4 — GRAFOS (Neo4j / Cypher)
// Modelo: grafo de propriedades com nós agregados por província.
// Cada statement é autocontido (MATCH/MERGE por chave natural), para
// funcionar tanto no Neo4j Browser quanto no cypher-shell -f.
// =====================================================================

// ---------------------------------------------------------------------
// 0. NÓS
// ---------------------------------------------------------------------
MERGE (o:Occupation {noc:'NOC_21232', name:'Software developers and programmers'});
MERGE (c:Country {name:'Brazil'});
MERGE (pr2011:Period {code:'2011-2021', label:'Residência permanente 2011 a 2021'});
MERGE (h:HousingIndicator {code:'PCT_UNAFFORDABLE', label:'Percent of households in unaffordable housing'});

MERGE (bc:Province {dguid:'2021A000259', name:'British Columbia', code:'BC'});
MERGE (on:Province {dguid:'2021A000235', name:'Ontario', code:'ON'});
MERGE (ab:Province {dguid:'2021A000248', name:'Alberta', code:'AB'});
MERGE (qc:Province {dguid:'2021A000224', name:'Quebec', code:'QC'});
MERGE (sk:Province {dguid:'2021A000247', name:'Saskatchewan', code:'SK'});
MERGE (nb:Province {dguid:'2021A000213', name:'New Brunswick', code:'NB'});
MERGE (nl:Province {dguid:'2021A000210', name:'Newfoundland and Labrador', code:'NL'});
MERGE (mb:Province {dguid:'2021A000246', name:'Manitoba', code:'MB'});
MERGE (ns:Province {dguid:'2021A000212', name:'Nova Scotia', code:'NS'});
MERGE (pei:Province {dguid:'2021A000211', name:'Prince Edward Island', code:'PEI'});
MERGE (yk:Province {dguid:'2021A000260', name:'Yukon', code:'YK'});
MERGE (nwt:Province {dguid:'2021A000261', name:'Northwest Territories', code:'NWT'});
MERGE (nu:Province {dguid:'2021A000262', name:'Nunavut', code:'NU'});

MERGE (s_job:Source {code:'JOB_BANK_2025', name:'Job Bank/ESDC Wages'});
MERGE (s_imm:Source {code:'STATCAN_0307', name:'Statistics Canada 98-10-0307-01'});
MERGE (s_hous:Source {code:'STATCAN_0258', name:'Statistics Canada 98-10-0258-01'});

// ---------------------------------------------------------------------
// 1. HAS_WAGE (salário mediano, CAD/h, referência 2023-2024)
// ---------------------------------------------------------------------
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='BC' MERGE (p)-[:HAS_WAGE {median:52.40, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='ON' MERGE (p)-[:HAS_WAGE {median:48.08, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='AB' MERGE (p)-[:HAS_WAGE {median:48.08, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='SK' MERGE (p)-[:HAS_WAGE {median:48.07, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='NB' MERGE (p)-[:HAS_WAGE {median:45.67, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='QC' MERGE (p)-[:HAS_WAGE {median:45.67, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='NL' MERGE (p)-[:HAS_WAGE {median:43.75, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='MB' MERGE (p)-[:HAS_WAGE {median:41.03, reference_period:'2023-2024'}]->(o);
MATCH (p:Province), (o:Occupation {noc:'NOC_21232'}) WHERE p.code='NS' MERGE (p)-[:HAS_WAGE {median:40.87, reference_period:'2023-2024'}]->(o);

// ---------------------------------------------------------------------
// 2. HAS_COMMUNITY (brasileiros, Censo 2021)
// ---------------------------------------------------------------------
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='ON' MERGE (p)-[:HAS_COMMUNITY {count:23120, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='QC' MERGE (p)-[:HAS_COMMUNITY {count:9700, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='BC' MERGE (p)-[:HAS_COMMUNITY {count:8765, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='AB' MERGE (p)-[:HAS_COMMUNITY {count:3800, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='MB' MERGE (p)-[:HAS_COMMUNITY {count:1810, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NS' MERGE (p)-[:HAS_COMMUNITY {count:435, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='SK' MERGE (p)-[:HAS_COMMUNITY {count:380, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NB' MERGE (p)-[:HAS_COMMUNITY {count:240, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NL' MERGE (p)-[:HAS_COMMUNITY {count:90, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='PEI' MERGE (p)-[:HAS_COMMUNITY {count:85, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='YK' MERGE (p)-[:HAS_COMMUNITY {count:0, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NWT' MERGE (p)-[:HAS_COMMUNITY {count:10, census_year:2021}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NU' MERGE (p)-[:HAS_COMMUNITY {count:10, census_year:2021}]->(c);

// ---------------------------------------------------------------------
// 3. ARRIVED_IN (brasileiros que obtiveram residência permanente em 2011-2021)
// ---------------------------------------------------------------------
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='ON' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:12070}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='BC' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:6065}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='QC' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:5285}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='AB' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:1985}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='MB' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:1495}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NS' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:305}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='SK' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:220}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NB' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:205}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='PEI' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:60}]->(c);
MATCH (p:Province), (c:Country {name:'Brazil'}) WHERE p.code='NL' MERGE (p)-[:ARRIVED_IN {period:'2011-2021', count:50}]->(c);

// ---------------------------------------------------------------------
// 3b. CONCENTRATES (período 2011-2021 → província; brasileiros que obtiveram residência permanente no período)
// Mesmo valor de ARRIVED_IN, mas ligado ao nó Period, como no desenho do modelo.
// ---------------------------------------------------------------------
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='ON' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:12070}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='BC' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:6065}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='QC' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:5285}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='AB' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:1985}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='MB' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:1495}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='NS' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:305}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='SK' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:220}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='NB' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:205}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='PEI' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:60}]->(p);
MATCH (pr:Period {code:'2011-2021'}), (p:Province) WHERE p.code='NL' MERGE (pr)-[:CONCENTRATES {origin:'Brazil', count:50}]->(p);

// ---------------------------------------------------------------------
// 4. HAS_HOUSING (inquilinos em moradia inacessível, %)
// ---------------------------------------------------------------------
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='ON' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:38.4}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='BC' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:37.8}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='NS' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:34.7}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='AB' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:34.0}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='MB' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:33.5}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='SK' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:33.1}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='NL' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:32.5}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='PEI' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:30.2}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='NB' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:28.0}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='QC' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:25.2}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='YK' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:24.9}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='NWT' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:15.6}]->(h);
MATCH (p:Province), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE p.code='NU' MERGE (p)-[:HAS_HOUSING {tenure:'RENTER', indicator:'Percent of households in unaffordable housing', value:5.2}]->(h);

// ---------------------------------------------------------------------
// 5. SIMILAR_TO (mesma faixa salarial ou habitacional)
// ---------------------------------------------------------------------
MATCH (a:Province), (b:Province) WHERE a.code='AB' AND b.code='ON' MERGE (a)-[:SIMILAR_TO {metric:'salary'}]->(b);
MATCH (a:Province), (b:Province) WHERE a.code='ON' AND b.code='AB' MERGE (a)-[:SIMILAR_TO {metric:'salary'}]->(b);
MATCH (a:Province), (b:Province) WHERE a.code='NB' AND b.code='QC' MERGE (a)-[:SIMILAR_TO {metric:'salary'}]->(b);
MATCH (a:Province), (b:Province) WHERE a.code='QC' AND b.code='NB' MERGE (a)-[:SIMILAR_TO {metric:'salary'}]->(b);
MATCH (a:Province), (b:Province) WHERE a.code='MB' AND b.code='SK' MERGE (a)-[:SIMILAR_TO {metric:'housing'}]->(b);
MATCH (a:Province), (b:Province) WHERE a.code='SK' AND b.code='MB' MERGE (a)-[:SIMILAR_TO {metric:'housing'}]->(b);

// ---------------------------------------------------------------------
// 6. SOURCED_FROM
// ---------------------------------------------------------------------
MATCH (s:Source), (o:Occupation {noc:'NOC_21232'}) WHERE s.code='JOB_BANK_2025' MERGE (s)-[:SOURCED_FROM]->(o);
MATCH (s:Source), (c:Country {name:'Brazil'}) WHERE s.code='STATCAN_0307' MERGE (s)-[:SOURCED_FROM]->(c);
MATCH (s:Source), (h:HousingIndicator {code:'PCT_UNAFFORDABLE'}) WHERE s.code='STATCAN_0258' MERGE (s)-[:SOURCED_FROM]->(h);

// ---------------------------------------------------------------------
// Q01' — Mesma faixa salarial (similaridade)
// ---------------------------------------------------------------------
MATCH (a:Province)-[wa:HAS_WAGE]->(:Occupation)
MATCH (b:Province)-[wb:HAS_WAGE]->(:Occupation)
WHERE a <> b AND abs(wa.median - wb.median) <= 0.01
RETURN a.name AS provincia, b.name AS provincia_similar, wa.median AS mediana
ORDER BY a.name;

// Q02' — Caminho período 2011-2021 → província → Brasil (maior volume)
MATCH (pr:Period {code:'2011-2021'})-[r:CONCENTRATES]->(p:Province)-[:HAS_COMMUNITY]->(:Country {name:'Brazil'})
RETURN p.name AS provincia, r.count AS residentes_permanentes_2011_2021
ORDER BY r.count DESC;

// Q03' — Províncias com acessibilidade habitacional semelhante
MATCH (a:Province)-[ha:HAS_HOUSING]->(:HousingIndicator)
MATCH (b:Province)-[hb:HAS_HOUSING]->(:HousingIndicator)
WHERE a <> b AND ha.tenure='RENTER' AND hb.tenure='RENTER'
  AND abs(ha.value - hb.value) <= 0.5
RETURN a.name AS provincia, b.name AS provincia_similar, ha.value AS inacessibilidade
ORDER BY a.name;

// Q04' — Salário alto + comunidade numerosa no mesmo nó
MATCH (p:Province)-[w:HAS_WAGE]->(:Occupation)
MATCH (p)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
WHERE w.median >= 45.67 AND cm.count >= 1122.5
RETURN p.name AS provincia, w.median AS salario_mediano, cm.count AS brasileiros
ORDER BY w.median DESC, cm.count DESC;

// Q05' — Residência permanente 2011-2021 → província de salário alto
MATCH (c:Country {name:'Brazil'})<-[r:ARRIVED_IN]-(p:Province)-[w:HAS_WAGE]->(:Occupation)
WHERE r.period='2011-2021' AND w.median >= 45.67
RETURN p.name AS provincia, r.count AS residentes_permanentes_2011_2021, w.median AS salario
ORDER BY r.count DESC;

// Q06' — Salário alto + moradia acessível no mesmo nó
MATCH (p:Province)-[w:HAS_WAGE]->(:Occupation)
MATCH (p)-[hh:HAS_HOUSING]->(:HousingIndicator)
WHERE hh.tenure='RENTER' AND w.median >= 45.67 AND hh.value <= 33.30
RETURN p.name AS provincia, w.median AS salario, hh.value AS inacessibilidade
ORDER BY hh.value;

// Q07' — Comunidade numerosa + moradia inacessível no mesmo nó
MATCH (p:Province)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
MATCH (p)-[hh:HAS_HOUSING]->(:HousingIndicator)
WHERE hh.tenure='RENTER' AND cm.count >= 1122.5 AND hh.value >= 33.30
RETURN p.name AS provincia, cm.count AS brasileiros, hh.value AS inacessibilidade
ORDER BY cm.count DESC;

// Q08' — Comunidades por presença brasileira (somente as 10 províncias)
MATCH (p:Province)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
WHERE NOT p.code IN ['YK','NWT','NU']
WITH p, cm.count AS n, CASE WHEN cm.count >= 1122.5 THEN 'ALTA' ELSE 'BAIXA' END AS grupo
RETURN grupo, collect(p.name) AS provincias, size(collect(p.name)) AS quantidade
ORDER BY grupo DESC;

// Q09' — Hub central (nó com mais arestas de perfil)
MATCH (p:Province)-[r]->()
WITH p, count(r) AS grau, count(DISTINCT type(r)) AS tipos
RETURN p.name AS provincia, grau, tipos
ORDER BY tipos DESC, grau DESC;

// Q10' — Ausência da aresta HAS_WAGE
MATCH (p:Province)
WHERE NOT EXISTS { (p)-[:HAS_WAGE]->(:Occupation) }
OPTIONAL MATCH (p)-[cm:HAS_COMMUNITY]->(:Country {name:'Brazil'})
OPTIONAL MATCH (p)-[hh:HAS_HOUSING {tenure:'RENTER'}]->(:HousingIndicator)
RETURN p.name AS provincia, cm.count AS brasileiros, hh.value AS inacessibilidade
ORDER BY cm.count DESC;
