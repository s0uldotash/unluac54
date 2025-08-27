@echo off
setlocal enabledelayedexpansion

if "%~1"=="" (
    echo Please drag and drop a folder onto this script.
    pause
    exit /b
)

cd /d "%~1"

for /r %%F in (*.luac) do (
    echo Processing: %%F
    java -jar unluac54.jar "%%F" > "%%~dpnF.lua"
)

echo Done processing all .luac files.
pause
