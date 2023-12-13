@echo off
setlocal enabledelayedexpansion

REM Elevate this script and enable delayed expansion
set "params=%*"
cd /d "%~dp0" && ( if exist "%temp%\getadmin.vbs" del "%temp%\getadmin.vbs" ) && fsutil dirty query %systemdrive% 1>nul 2>nul || (  echo Set UAC = CreateObject^("Shell.Application"^) : UAC.ShellExecute "cmd.exe", "/V:ON /c cd ""%~sdp0"" && %~s0 %params%", "", "runas", 1 >> "%temp%\getadmin.vbs" && "%temp%\getadmin.vbs" && exit /B )



REM ==============================================================================================
REM VXP: FIXME: This symlink.data thing looks a BIT overengineered at a moment (2023.12.07)
REM I don't know why I can't just go through every binary in src_main\build\!build_config!
REM and symlink them to their respective folders in leak_root_folder.
REM 
REM The only thing I can think about is:
REM Imagine Debug does have all the binaries built, and Release does not.
REM If I want to symlink Debug, and then Release - I will meet the next state:
REM some of binaries will be from Release, and some - from Debug. This is bad.
REM 
REM However, I think there could be workaround too.
REM In Debug to Release case I can make a list from Debug build,
REM remove all the binaries from leak root folder, based on this list, and proceed to symlink.
REM Release to Debug - vice versa.
REM 
REM For some time I will leave this system. I hope I'll find enough body resources to redo this
REM the way it will not look overengineered, and will work flawlessly.
REM 
REM P.S.: THings to review in future: src_main\premake5.lua, "symlink" action thing
REM 
REM P.P.S.: I can leave "local prj = project("projname") prj.build_folders = {"folder"}" stuff alone.
REM It looks pretty nice and functional enough, so I can write premake scripts easier in future
REM ==============================================================================================



REM Symlink all the files that should be at %1 folder
REM with their respective ones at codebase from %2 build config.
REM For example (if ran from leak's root folder):
REM
REM cd /D %~dp0
REM symlink . Debug
REM
REM This above should symlink all of the binaries from
REM leak_root_folder\src_main\build\Debug
REM VXP: UPD: Not anymore. It links with i.e. tier0\Debug\tier0.dll
REM to the leak_root_folder\bin\tier0.dll

REM VXP: NOTE: Premake generates symlink.data, and it looks like this:
REM --------------
REM path_to_binary*name_of_binary*[build_config_folder_postfix]*relative_destination_folder
REM 
REM build_config_folder_postfix is used for stdshader binaries (i.e. !build_config!_dx9).
REM Otherwise it equals to one space (" ")
REM --------------



REM loc: !leak root folder!/src_main/gameui
REM name: gameui
REM cfgpostfix:
REM folder: hl2/bin



REM mklink destinationfile sourcefile



cd /D %~dp0

set dest_path=%1
set build_config=%2

if "!dest_path!"=="" goto error
if "!build_config!"=="" goto error

echo Trying to symlink !build_config! configuration
echo.

for /F "eol=; tokens=1,2,3,4 delims=*" %%i in (symlink.data) do (
	set loc=%%i
	set name=%%j
	set cfgpostfix=%%k
	set folder=%%l

	REM Hope I will not change this naming "convention"
	if "!cfgpostfix!"==" " (
		set srcpath=!loc!/!build_config!/!name!
	) else (
		set srcpath=!loc!/!build_config!_!cfgpostfix!/!name!
	)
	set destpath=!dest_path!/!folder!

	REM Fix forward slashes
	set "srcpath=!srcpath:/=\!"
	set "destpath=!destpath:/=\!"

	REM echo Copy
	REM echo     !srcpath! .dll/.exe/.pdb
	REM echo to
	REM echo     !destpath!
	REM echo.

	REM Copying
	REM if exist !srcpath!.dll copy /B /Y !srcpath!.dll !destpath!
	REM if exist !srcpath!.exe copy /B /Y !srcpath!.exe !destpath!
	REM if exist !srcpath!.pdb copy /B /Y !srcpath!.pdb !destpath!

	echo "!srcpath!.***" to "!destpath!\!name!.***"

	REM Safety: if file exists at destination path - remove it
	if exist "!destpath!\!name!.dll" del /F /Q "!destpath!\!name!.dll"
	if exist "!destpath!\!name!.exe" del /F /Q "!destpath!\!name!.exe"
	if exist "!destpath!\!name!.pdb" del /F /Q "!destpath!\!name!.pdb"

	REM Symlinking
	if exist "!srcpath!.dll" mklink "!destpath!\!name!.dll" "!srcpath!.dll"
	if exist "!srcpath!.exe" mklink "!destpath!\!name!.exe" "!srcpath!.exe"
	if exist "!srcpath!.pdb" mklink "!destpath!\!name!.pdb" "!srcpath!.pdb"

	echo.
)

:done
pause
exit /B

:error
echo.
echo Cannot proceed.
echo.
pause
exit /B
