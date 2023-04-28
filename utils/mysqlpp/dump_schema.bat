@echo off
setlocal enabledelayedexpansion

set param1=%*


REM Find a MySQL installation
set mysql_path=
for /F "skip=2 tokens=3,* delims= " %%a in ('reg query "HKLM\SOFTWARE\MySQL AB\MySQL Server 8.0" /v Location /reg:32') do (
	set mysql_path=%%a %%b
)

if "!mysql_path!" equ "" (
	if "!param1!" equ "" (
		call :error Cannot find MySQL installation. Pass it manually with trailing slash.&goto criticalerror
	)

	set mysql_path=!param1!
)

REM echo "!mysql_path!bin\mysqldump.exe"
"!mysql_path!bin\mysqldump.exe" --single-transaction --no-data -u trackeruser -p --databases Tracker > tracker.sql
if !ERRORLEVEL! neq 0 call :error Cannot dump Tracker database&goto criticalerror


:success
echo.
echo All is done.
echo.
pause
exit /B


:error
set err=%*
echo.
echo !err!. (EL: !ERRORLEVEL!)
echo.
pause
exit /B

:criticalerror
exit /B