@echo off
setlocal enabledelayedexpansion

REM Elevate this script and enable delayed expansion
set "params=%*"
cd /d "%~dp0" && ( if exist "%temp%\getadmin.vbs" del "%temp%\getadmin.vbs" ) && fsutil dirty query %systemdrive% 1>nul 2>nul || (  echo Set UAC = CreateObject^("Shell.Application"^) : UAC.ShellExecute "cmd.exe", "/V:ON /c cd ""%~sdp0"" && %~s0 %params%", "", "runas", 1 >> "%temp%\getadmin.vbs" && "%temp%\getadmin.vbs" && exit /B )



REM Usage: compile [/build] [/symlink] [build_config]

REM The last one should always be a build configuration (Debug or Release)
REM Default build config is Debug



:loop
if "%1"=="" goto exitloop

set param=%1
set prefix=!param:~0,1!

REM The prefix is '/'
if "!prefix!"=="/" (
	set mode=!param:~1!
	if "!mode!"=="build" set execute1=build
	if "!mode!"=="symlink" set execute2=symlink
) else (
	set build_config=!param!
)

shift
goto loop



:exitloop
echo.
echo Executing...

if "!build_config!"=="" set build_config=Debug
if "!execute1!" neq "" echo Running !execute1!&&call !execute1! !build_config!
if "!execute2!" neq "" echo Running !execute2!&&call !execute2! !build_config!

pause