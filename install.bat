@echo off
chcp 65001 >nul
pushd "%~dp0"
echo M1K3-DomCheck - Windows Installation
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\install.ps1"
popd
echo.
pause
