@echo off
REM Installs Jerry's commonly-used pi extensions.
REM Safe to re-run; pi will skip already-installed packages.

where pi >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: pi CLI not found on PATH. Install it first: https://pi.dev
    exit /b 1
)

echo Installing pi extensions...

call pi install npm:@jerryan/pi-pyvenv
if %errorlevel% neq 0 echo WARNING: failed to install pi-pyvenv

call pi install npm:pi-mxc
if %errorlevel% neq 0 echo WARNING: failed to install pi-mxc

call pi install npm:pi-subagent-rev
if %errorlevel% neq 0 echo WARNING: failed to install pi-subagent-rev

echo.
echo Done! Installed extensions:
pi list
