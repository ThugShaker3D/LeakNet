@echo off
setlocal enabledelayedexpansion

set isadmin=0
REM fsutil dirty query %systemdrive% >nul 2>&1 && set isadmin=1
net session >nul 2>&1 && set isadmin=1

set source=%1
set destination=%2

if "!source!"=="" goto quit
if "!destination!"=="" goto quit

if "!isadmin!"=="1" (
	mklink !destination! !source!
) else (
	REM robocopy /MIR !source! !destination!
	copy /Y /B !source! !destination!
)

:quit
exit /B