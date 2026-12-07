@echo off
setlocal DisableDelayedExpansion
rem Optional overrides: remove "rem " below and enter your own value.
rem set "CLASH_PORT=7890"
rem set "ANTIGRAVITY_APP=D:\Apps\Antigravity\Antigravity.exe"

set "ACTION=Launch"
if /i "%~1"=="--check" set "ACTION=Check"
if not "%~1"=="" if /i not "%~1"=="--check" goto usage
if not "%~2"=="" goto usage
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0launcher.ps1" -Action "%ACTION%"
set "RESULT=%ERRORLEVEL%"
if "%~1"=="" if not "%RESULT%"=="0" pause
exit /b %RESULT%

:usage
echo Usage: Antigravity-Proxy.cmd [--check]
exit /b 2
