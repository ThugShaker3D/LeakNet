@echo off
setlocal enabledelayedexpansion

REM Elevate this script and enable delayed expansion
REM set "params=%*"
REM cd /d "%~dp0" && ( if exist "%temp%\getadmin.vbs" del "%temp%\getadmin.vbs" ) && fsutil dirty query %systemdrive% 1>nul 2>nul || (  echo Set UAC = CreateObject^("Shell.Application"^) : UAC.ShellExecute "cmd.exe", "/V:ON /c cd ""%~sdp0"" && %~s0 %params%", "", "runas", 1 >> "%temp%\getadmin.vbs" && "%temp%\getadmin.vbs" && exit /B )



REM Usage: compile [/premake] [/build] [/symlink] [build_config]

REM The last one should always be a build configuration (Debug or Release)
REM Default build config is Debug



:loop
if "%1"=="" goto exitloop

set param=%1
set prefix=!param:~0,1!

REM The prefix is '/'
if "!prefix!"=="/" (
	set mode=!param:~1!
	if "!mode!"=="premake" set haspremake=1
	if "!mode!"=="build" set hasbuild=1
	if "!mode!"=="symlink" set hassymlink=1
	if "!mode!"=="?" set showusage=1
) else (
	set build_config=!param!
)

shift
goto loop



:exitloop
echo.

if "!build_config!"=="" set build_config=Debug
echo Executing scripts for !build_config!...
if "!haspremake!"=="1"	set e=1&&	echo Running Premake&&	call premake&					if "!ERRORLEVEL!" neq "0" set hasbuild=&&set hassymlink=&&	echo Premake error
if "!hasbuild!"=="1"	set e=1&&	echo Running build&&	call build !build_config!&		if "!ERRORLEVEL!" neq "0" set hassymlink=&&					echo Build error
if "!hassymlink!"=="1"	set e=1&&	echo Running symlink&&	call symlink !build_config!&	if "!ERRORLEVEL!" neq "0" 									echo Symlink error
if "!showusage!"=="1"	goto usage

REM Default actions if no parameters passed:
REM if "!e!"=="" echo Nothing to run. Quitting&&	echo.
if "!e!"=="" compile /premake /build /symlink !build_config!

:pausequit
pause
goto quit

:quit
exit /B

:usage
echo.
echo Usage: compile [/premake] [/build] [/symlink] [build_config]
echo Defaults: compile /premake /build /symlink Debug
echo.
goto quit
