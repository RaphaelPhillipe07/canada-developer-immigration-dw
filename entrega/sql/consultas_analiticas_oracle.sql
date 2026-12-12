-- =====================================================================
-- CONSULTAS ANALITICAS - DW_CANADA (Oracle)
-- Executar conectado ao schema DW_CANADA apos a carga do ETL.
-- Exportar os resultados para evidence/oracle/ e anexar ao PDF.
-- =====================================================================

-- Q01 - Maiores salarios medianos
SELECT RANK() OVER (ORDER BY f.vl_salario_mediano DESC) AS posicao, p.nm_provincia, f.vl_salario_mediano, f.vl_salario_minimo, f.vl_salario_maximo
FROM fato_salario f
JOIN dim_provincia p ON p.sk_provincia = f.sk_provincia
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO'
ORDER BY posicao, p.nm_provincia;

-- Q02 - Imigrantes do Brasil por periodo de chegada
SELECT p.nm_provincia, SUM(CASE WHEN pe.nr_ordem = 1 THEN i.qt_imigrantes END) AS antes_1980, SUM(CASE WHEN pe.nr_ordem = 2 THEN i.qt_imigrantes END) AS de_1980_a_1990, SUM(CASE WHEN pe.nr_ordem = 3 THEN i.qt_imigrantes END) AS de_1991_a_2000, SUM(CASE WHEN pe.nr_ordem = 4 THEN i.qt_imigrantes END) AS de_2001_a_2010, SUM(CASE WHEN pe.nr_ordem = 5 THEN i.qt_imigrantes END) AS de_2011_a_2021, SUM(i.qt_imigrantes) AS soma_periodos
FROM fato_imigracao i
JOIN dim_provincia p ON p.sk_provincia = i.sk_provincia
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA'
GROUP BY p.nm_provincia
ORDER BY soma_periodos DESC;

-- Q03 - Inquilinos com moradia inacessivel (>=30% da renda)
SELECT RANK() OVER (ORDER BY h.vl_medida DESC) AS posicao, p.nm_provincia, h.vl_medida AS pc_inquilinos_inacessivel
FROM fato_habitacao h
JOIN dim_provincia p ON p.sk_provincia = h.sk_provincia
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing'
ORDER BY posicao, p.nm_provincia;

-- Q04 - Salario alto e comunidade brasileira numerosa
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),

lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT nm_provincia, vl_salario AS salario_mediano, qt_brasileiros
FROM lim
WHERE vl_salario >= md_salario AND qt_brasileiros >= md_comunidade
ORDER BY vl_salario DESC, qt_brasileiros DESC;

-- Q05 - Parcela das chegadas 2011-2021 nas provincias de salario alto
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade,

MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT md_salario AS limiar_salario, SUM(CASE WHEN vl_salario >= md_salario THEN qt_2011_2021 END) AS chegadas_salario_alto, SUM(qt_2011_2021) AS chegadas_9_provincias, ROUND(100 * SUM(CASE WHEN vl_salario >= md_salario THEN qt_2011_2021 END) / SUM(qt_2011_2021), 1) AS pct_chegadas
FROM lim
WHERE vl_salario IS NOT NULL
GROUP BY md_salario;

-- Q06 - Salario alto e menor comprometimento com moradia
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS

md_inacessivel
FROM base b )
SELECT nm_provincia, vl_salario AS salario_mediano, pc_inacessivel
FROM lim
WHERE vl_salario >= md_salario AND pc_inacessivel <= md_inacessivel
ORDER BY pc_inacessivel;

-- Q07 - Comunidade brasileira numerosa e moradia menos acessivel
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT nm_provincia, qt_brasileiros, pc_inacessivel
FROM lim
WHERE fl_provincia = 1 AND qt_brasileiros >= md_comunidade AND pc_inacessivel >= md_inacessivel
ORDER BY qt_brasileiros DESC;

-- Q08 - Maiores x menores comunidades (5 + 5)
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao =
h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT grupo, MEDIAN(vl_salario) AS mediana_salario, COUNT(vl_salario) AS provincias_com_salario, MEDIAN(pc_inacessivel) AS mediana_inacessivel
FROM (SELECT b.*, CASE WHEN ROW_NUMBER() OVER (ORDER BY qt_brasileiros DESC) <= 5

THEN '1-MAIORES' ELSE '2-MENORES' END AS grupo
FROM base b
WHERE fl_provincia = 1) g
GROUP BY grupo
ORDER BY grupo;

-- Q09 - Indice de equilibrio (min-max, pesos 1/3, moradia invertida)
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]' ),
hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT RANK() OVER (ORDER BY indice DESC) AS posicao, nm_provincia, ROUND(indice, 1) AS indice
FROM (SELECT nm_provincia, 100 * ( (vl_salario - MIN(vl_salario) OVER ()) / (MAX(vl_salario) OVER () - MIN(vl_salario) OVER ())

+ (qt_brasileiros - MIN(qt_brasileiros) OVER ()) / (MAX(qt_brasileiros) OVER () - MIN(qt_brasileiros) OVER ()) + 1 - (pc_inacessivel - MIN(pc_inacessivel) OVER ()) / (MAX(pc_inacessivel) OVER () - MIN(pc_inacessivel) OVER ()) ) / 3 AS indice
FROM base
WHERE fl_provincia = 1 AND vl_salario IS NOT NULL) t
ORDER BY posicao;

-- Q10 - Jurisdicoes sem salario provincial
WITH sal AS (
SELECT f.sk_provincia, f.vl_salario_mediano AS vl_salario
FROM fato_salario f
JOIN dim_disponibilidade_salario d ON d.sk_disponibilidade_salario = f.sk_disponibilidade_salario
WHERE d.cd_disponibilidade = 'PROVINCIAL_PUBLICADO' ),
com AS (
SELECT dguid AS cd_dguid, TO_NUMBER(immigrants_3) AS qt_brasileiros
FROM stg_statcan_imigracao
WHERE place_of_birth_290 LIKE 'Brazil%' AND age_8d = 'Total - Age' AND gender_3 = 'Total - Gender' ),
cheg AS (
SELECT i.sk_provincia, i.qt_imigrantes AS qt_2011_2021
FROM fato_imigracao i
JOIN dim_pais_nascimento n ON n.sk_pais_nascimento = i.sk_pais_nascimento
JOIN dim_periodo_imigracao pe ON pe.sk_periodo_imigracao = i.sk_periodo_imigracao
WHERE n.cd_pais_nascimento = 'BRA' AND pe.cd_periodo_imigracao = '[8]'
), hab AS (
SELECT h.sk_provincia, h.vl_medida AS pc_inacessivel
FROM fato_habitacao h
JOIN dim_tenencia t ON t.sk_tenencia = h.sk_tenencia
JOIN dim_indicador_habitacao i ON i.sk_indicador_habitacao = h.sk_indicador_habitacao
WHERE t.cd_tenencia = 'RENTER' AND i.cd_indicador_habitacao = 'Percent of households in unaffordable housing' ),
base AS (
SELECT p.nm_provincia, p.sg_provincia_jobbank AS sg, CASE WHEN p.sg_provincia_jobbank IN ('YK','NWT','NU') THEN 0 ELSE 1 END AS fl_provincia, s.vl_salario, c.qt_brasileiros, g.qt_2011_2021, h.pc_inacessivel
FROM dim_provincia p LEFT JOIN sal s ON s.sk_provincia = p.sk_provincia LEFT JOIN com c ON c.cd_dguid = p.cd_dguid LEFT JOIN cheg g ON g.sk_provincia = p.sk_provincia LEFT JOIN hab h ON h.sk_provincia = p.sk_provincia ),
lim AS (
SELECT b.*, MEDIAN(vl_salario) OVER () AS md_salario, MEDIAN(CASE WHEN fl_provincia = 1 THEN qt_brasileiros END) OVER () AS md_comunidade, MEDIAN(CASE WHEN fl_provincia = 1 THEN pc_inacessivel END) OVER () AS md_inacessivel
FROM base b )
SELECT b.nm_provincia, b.qt_brasileiros, b.pc_inacessivel, f.cd_regiao_origem AS ref_regional_salario
FROM base b
JOIN dim_provincia p ON p.nm_provincia = b.nm_provincia
JOIN fato_salario f ON f.sk_provincia = p.sk_provincia
WHERE b.vl_salario IS NULL
ORDER BY b.qt_brasileiros DESC;
