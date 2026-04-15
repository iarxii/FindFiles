@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM Usage:
REM   FindFiles_Dir.bat "C:\RootFolder" "*.pdf"
REM   FindFiles_Dir.bat "D:\Data" "*.*"

set "ROOT=%~1"
set "PATTERN=%~2"

if not defined ROOT set "ROOT=%CD%"
if not defined PATTERN set "PATTERN=*.*"

if not exist "%ROOT%\" (
  echo [ERROR] Root folder not found: "%ROOT%"
  exit /b 2
)

set "OUT=found_files.txt"

REM /A:-D = files only, no directories
REM /B = bare format
REM /S = recursive
REM /O:N = name sort (optional, costs a little)
REM /-C = no thousands separator (minor)
dir "%ROOT%\%PATTERN%" /A:-D /B /S /-C > "%OUT%"

echo [OK] Done. Results saved to "%OUT%"
endlocal
exit /b 0