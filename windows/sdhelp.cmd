@echo off
setlocal DisableDelayedExpansion

:INIT
cd /d "%~dp0"

:MAIN
echo %~nx0 -^> sd-server.txt, sd-cli.txt
echo.

sd-server.exe --help >sd-server.txt
sd-cli.exe --help >sd-cli.txt

echo.
echo Done (exit code %errorlevel%)

:END
endlocal

