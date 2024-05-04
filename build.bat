@echo off
setlocal enabledelayedexpansion

set build_config=%1
set msbuild_params=-maxCpuCount -v:m -noLogo -clp:Summary;NoItemAndPropertyList -low

if "!build_config!"=="" set build_config=Debug

msbuild everything.sln -p:configuration=!build_config! !msbuild_params!
