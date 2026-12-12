-- =====================================================================
-- VERIFICACAO DO DW_CANADA (Oracle)
-- Executar conectado como DW_CANADA no PDB XEPDB1.
-- =====================================================================
SET PAGESIZE 200
SET LINESIZE 200
SET FEEDBACK ON

PROMPT === CONTAGENS DAS 16 TABELAS ===
SELECT 'stg_job_bank_wages' tabela, COUNT(*) qtd FROM stg_job_bank_wages
UNION ALL SELECT 'stg_statcan_imigracao', COUNT(*) FROM stg_statcan_imigracao
UNION ALL SELECT 'stg_statcan_habitacao', COUNT(*) FROM stg_statcan_habitacao
UNION ALL SELECT 'dim_provincia', COUNT(*) FROM dim_provincia
UNION ALL SELECT 'dim_ocupacao', COUNT(*) FROM dim_ocupacao
UNION ALL SELECT 'dim_tempo_salario', COUNT(*) FROM dim_tempo_salario
UNION ALL SELECT 'dim_disponibilidade_salario', COUNT(*) FROM dim_disponibilidade_salario
UNION ALL SELECT 'dim_tempo_censo', COUNT(*) FROM dim_tempo_censo
UNION ALL SELECT 'dim_pais_nascimento', COUNT(*) FROM dim_pais_nascimento
UNION ALL SELECT 'dim_periodo_imigracao', COUNT(*) FROM dim_periodo_imigracao
UNION ALL SELECT 'dim_tenencia', COUNT(*) FROM dim_tenencia
UNION ALL SELECT 'dim_indicador_habitacao', COUNT(*) FROM dim_indicador_habitacao
UNION ALL SELECT 'dim_fonte', COUNT(*) FROM dim_fonte
UNION ALL SELECT 'fato_salario', COUNT(*) FROM fato_salario
UNION ALL SELECT 'fato_imigracao', COUNT(*) FROM fato_imigracao
UNION ALL SELECT 'fato_habitacao', COUNT(*) FROM fato_habitacao
ORDER BY 1;

PROMPT === DUPLICATAS NAS FATOS (esperado 0) ===
SELECT 'fato_salario' tabela, COUNT(*) grupos_duplicados
FROM (SELECT sk_provincia, sk_ocupacao, sk_tempo_salario
      FROM fato_salario
      GROUP BY sk_provincia, sk_ocupacao, sk_tempo_salario
      HAVING COUNT(*) > 1)
UNION ALL
SELECT 'fato_imigracao', COUNT(*)
FROM (SELECT sk_provincia, sk_pais_nascimento, sk_periodo_imigracao, sk_tempo_censo
      FROM fato_imigracao
      GROUP BY sk_provincia, sk_pais_nascimento, sk_periodo_imigracao, sk_tempo_censo
      HAVING COUNT(*) > 1)
UNION ALL
SELECT 'fato_habitacao', COUNT(*)
FROM (SELECT sk_provincia, sk_tenencia, sk_indicador_habitacao, sk_tempo_censo
      FROM fato_habitacao
      GROUP BY sk_provincia, sk_tenencia, sk_indicador_habitacao, sk_tempo_censo
      HAVING COUNT(*) > 1);
