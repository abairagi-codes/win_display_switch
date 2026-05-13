@echo off
setlocal
set "STATE_FILE=%TEMP%\display_state.txt"

:: Check if the state file exists. If not, create it assuming we start at Internal.
if not exist "%STATE_FILE%" echo internal > "%STATE_FILE%"

:: Read the last saved state
set /p current_state=<"%STATE_FILE%"

echo ===============================
echo Last Saved State: %current_state%
echo ===============================

if "%current_state%"=="internal " (
    echo [ACTION] Switching to EXTEND...
    DisplaySwitch.exe /extend
    echo extended > "%STATE_FILE%"
) else (
    echo [ACTION] Switching to INTERNAL...
    DisplaySwitch.exe /internal
    echo internal > "%STATE_FILE%"
)

echo State updated.
timeout /t 2 >nul
exit