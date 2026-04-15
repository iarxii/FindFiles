@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM Usage:
REM   FindFiles_KeywordFast.bat "E:\" "invoice"
REM   FindFiles_KeywordFast.bat "E:\" "2026 Q1"
REM Notes:
REM   - Searches keyword(s) in FULL PATH (folder + filename)
REM   - Case-insensitive

set "ROOT=%~1"
set "KEYWORDS=%~2"

if not defined ROOT set "ROOT=%CD%"
if not defined KEYWORDS (
  echo [ERROR] Provide keywords. Example:
  echo   %~nx0 "E:\" "invoice"
  exit /b 2
)

if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
if not exist "%ROOT%\" (
  echo [ERROR] Root folder not found: "%ROOT%"
  exit /b 2
)

set "TMP=%TEMP%\_allpaths_%RANDOM%.txt"
set "OUT=found_files.txt"

REM 1) FAST enumerate all files (no copy)
robocopy "%ROOT%" "%ROOT%\__robocopy_listonly__" *.* /L /S /FP /R:0 /W:0 /XJ /XJD /XJF ^
  /NJH /NJS /NDL /NC /NS /NP > "%TMP%"

REM 2) Filter by keyword(s) in the path
REM /I = case-insensitive
REM /C:"text" = treat as literal string (keeps spaces)
findstr /I /C:"%KEYWORDS%" "%TMP%" > "%OUT%"

del /q "%TMP%" >nul 2>&1

echo [OK] Keyword search complete.
echo      Root     : "%ROOT%"
echo      Keywords : "%KEYWORDS%"
echo      Output   : "%OUT%"
endlocal
exit /b 0