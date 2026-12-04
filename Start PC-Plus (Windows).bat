@echo off
rem Starter det originale PC-Plus i DOSBox-X.
cd /d "%~dp0"
if not exist "Udskrifter" mkdir "Udskrifter"
set "DBX="
rem Sikre installationsmapper foerst; den foerste der findes bruges.
if exist "%ProgramFiles%\DOSBox-X\dosbox-x.exe" (
  set "DBX=%ProgramFiles%\DOSBox-X\dosbox-x.exe"
  goto found
)
if exist "%ProgramFiles(x86)%\DOSBox-X\dosbox-x.exe" (
  set "DBX=%ProgramFiles(x86)%\DOSBox-X\dosbox-x.exe"
  goto found
)
if exist "%LOCALAPPDATA%\DOSBox-X\dosbox-x.exe" (
  set "DBX=%LOCALAPPDATA%\DOSBox-X\dosbox-x.exe"
  goto found
)
if exist "C:\DOSBox-X\dosbox-x.exe" (
  set "DBX=C:\DOSBox-X\dosbox-x.exe"
  goto found
)
rem Kun PATH, ikke den aktuelle mappe.
for /f "delims=" %%I in ('where $PATH:dosbox-x.exe 2^>nul') do if not defined DBX set "DBX=%%I"
if not defined DBX (
  echo DOSBox-X er ikke installeret. Hent det gratis fra https://dosbox-x.com
  pause
  exit /b 1
)
:found
"%DBX%" -conf "dosbox-x.conf" -c "mount c C" -c "mount a DISKETTE -t floppy" -c "c:" -c "cd \PCPLUS" -c "PCPLUS"
