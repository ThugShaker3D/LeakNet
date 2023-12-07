@echo off
setlocal enabledelayedexpansion

set build_config=%1

if "!build_config!"=="" (
    msbuild everything.sln /p:configuration=Debug /maxCpuCount
) else (
    msbuild everything.sln /p:configuration=!build_config! /maxCpuCount
)
