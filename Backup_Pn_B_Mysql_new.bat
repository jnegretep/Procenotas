@echo off

set FECHA=%DATE% %TIME%
set FECHA=%FECHA:/=%
set FECHA=%FECHA::=-%
set FECHA=%FECHA:.=-%

MySqlDump.exe --opt -a --single-transaction -h 192.168.10.106 -u PNJoseLuis --password=PN12344321 --databases pn_bachiller> "C:\backup\BD_JLSB.Sql" 
ren C:\Backup\BD_JLSB.sql "BD_JLSB__%FECHA%".sql
