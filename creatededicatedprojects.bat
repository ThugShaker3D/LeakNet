@echo off

cmake -S . -B build_dedicated -A Win32 -DDEDICATED=ON %*

pause
