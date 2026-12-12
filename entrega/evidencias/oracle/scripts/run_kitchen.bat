@echo off
set JAVA_HOME=C:\jdk11\jdk-11.0.33.1+1
set KETTLE_HOME=C:\Users\User\Documents\canada-developer-immigration-dw
cd /d C:\Users\User\Documents\canada-developer-immigration-dw
call C:\pdi\data-integration\kitchen.bat -file="C:\Users\User\Documents\canada-developer-immigration-dw\etl\JOB_CARGA_DW.kjb" -level=Detailed -logfile=C:/Users/User/Documents/canada-developer-immigration-dw/evidence/oracle/03_pdi_carga_1.log
