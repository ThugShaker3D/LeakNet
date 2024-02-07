@echo off
setlocal enableextensions enabledelayedexpansion

REM Elevate this script and enable delayed expansion
set "params=%*"
cd /d "%~dp0" && ( if exist "%temp%\getadmin.vbs" del "%temp%\getadmin.vbs" ) && fsutil dirty query %systemdrive% 1>nul 2>nul || (  echo Set UAC = CreateObject^("Shell.Application"^) : UAC.ShellExecute "cmd.exe", "/V:ON /c cd ""%~sdp0"" && %~s0 %params%", "", "runas", 1 >> "%temp%\getadmin.vbs" && "%temp%\getadmin.vbs" && exit /B )



cd /D %~dp0

set build_config=%1

if "!build_config!"=="" goto error



devtools\premake\premake5.exe switch !build_config!



:done
REM pause
exit /B

:error
echo.
echo Cannot proceed.
echo.
pause
exit /B
