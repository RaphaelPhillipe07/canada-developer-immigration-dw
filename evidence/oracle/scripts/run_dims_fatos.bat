@echo off
set JAVA_HOME=C:\jdk11\jdk-11.0.33.1+1
set KETTLE_HOME=C:\Users\User\Documents\canada-developer-immigration-dw
cd /d C:\Users\User\Documents\canada-developer-immigration-dw
for %%f in (TR_DIM_PROVINCIA TR_DIM_OCUPACAO TR_DIM_TEMPO_SALARIO TR_DIM_DISPONIBILIDADE_SALARIO TR_DIM_TEMPO_CENSO TR_DIM_PAIS_NASCIMENTO TR_DIM_PERIODO_IMIGRACAO TR_DIM_TENENCIA TR_DIM_INDICADOR_HABITACAO TR_DIM_FONTE TR_FATO_SALARIO TR_FATO_IMIGRACAO TR_FATO_HABITACAO) do (
  echo === %%f ===
  call C:\pdi\data-integration\pan.bat -file="C:\Users\User\Documents\canada-developer-immigration-dw\etl\%%f.ktr" -level=Detailed -logfile="C:\Users\User\Documents\canada-developer-immigration-dw\evidence\oracle\step_%%f.log"
  if errorlevel 1 exit /b 1
)
exit /b 0
