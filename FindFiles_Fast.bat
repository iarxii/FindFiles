@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM =========================
REM Usage:
REM   FindFiles_Fast.bat "C:\RootFolder" "*.pdf"
REM   FindFiles_Fast.bat "D:\Data" "*.*"
REM Output:
REM   Writes results to: found_files.txt (in current folder)
REM =========================

set "ROOT=%~1"
set "PATTERN=%~2"

if not defined ROOT set "ROOT=%CD%"
if not defined PATTERN set "PATTERN=*.*"

REM Normalize root (remove trailing \)
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

if not exist "%ROOT%\" (
  echo [ERROR] Root folder not found: "%ROOT%"
  exit /b 2
)

set "OUT=found_files.txt"

REM ROBOCOPY "source" "dest" is required; we use a dummy dest that won't be created because of /L
REM /L = list only, no copy
REM /S = include subdirs, exclude empty
REM /FP = full path
REM /NJH /NJS /NDL /NC /NS /NP = reduce noise
REM /R:0 /W:0 = no retries, no waits
REM /XJ = exclude junctions (prevents loops)
REM /XJD /XJF = exclude junctioned dirs/files
REM Note: This lists files matching PATTERN.
robocopy "%ROOT%" "%ROOT%\__robocopy_listonly__" "%PATTERN%" /L /S /FP /R:0 /W:0 /XJ /XJD /XJF ^
  /NJH /NJS /NDL /NC /NS /NP > "%OUT%"

REM Robocopy returns codes >= 8 for failures; 0-7 are "success-ish" states.
set "RC=%ERRORLEVEL%"
if %RC% GEQ 8 (
  echo [WARN] Robocopy reported an errorlevel %RC%. Check access rights/paths.
) else (
  echo [OK] Done. Results saved to "%OUT%"
)

endlocal
exit /b 0