@echo off
setlocal
pushd "%~dp0" || exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Create-Shortcut.ps1"
set "shortcutExitCode=%errorlevel%"
if not "%shortcutExitCode%"=="0" (
    echo.
    echo Failed to create the shortcut. See the error above.
    echo Java 17 or newer, Windows x64, is required.
    echo Extract the entire ZIP before running this file.
)
pause
popd
exit /b %shortcutExitCode%
