@echo off
setlocal
cd /d "%~dp0"

rem Check that HEMTT exists before continuing
where /q hemtt
if ERRORLEVEL 1 (
    echo HEMTT is missing. Install it with:
    echo winget install hemtt
    timeout 30
    exit /b 1
)

rem Lint the mission code once
hemtt check
if ERRORLEVEL 1 exit /b 1

rem Build the mission folders and PBOs. The same lints run again for every map, so they go to a file
if not exist build mkdir build
hemtt build 2> build\lints.txt
if ERRORLEVEL 1 (
    echo The build failed, see build\lints.txt
    exit /b 1
)

echo.
