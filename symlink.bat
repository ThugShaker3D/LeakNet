@echo off
setlocal enableextensions enabledelayedexpansion

cd /D %~dp0

set build_config=%1

if "!build_config!"=="" goto error



devtools\premake\premake5.exe switch !build_config!
