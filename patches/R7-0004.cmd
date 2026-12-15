@echo off
rem R7-0004 - Rebirth Update fix: it offered R7-0001..0003 again although setup already applied them.
rem Downloads the fixed RebirthUpdate.exe (hash-checked), swaps it in, and marks 0001-0003 as installed.
set RU=%ProgramFiles%\Rebirth 7\RebirthUpdate.exe
set NEW=%TEMP%\RebirthUpdate.new.exe
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate.exe' -OutFile $env:NEW -UseBasicParsing; if ((Get-FileHash $env:NEW -Algorithm SHA256).Hash -ne '3E05923F823502BF447967F6A2731579A0DD0EEC7E64F524E948D3C82C1631F3') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
rem The running copy can be renamed (not overwritten), so move it aside first
del /f /q "%RU%.old" >nul 2>&1
move /y "%RU%" "%RU%.old" >nul
copy /y "%NEW%" "%RU%" >nul || (move /y "%RU%.old" "%RU%" >nul & exit /b 1)
del /f /q "%NEW%" >nul 2>&1
for %%U in (R7-0001 R7-0002 R7-0003 R7-0004) do (
  reg add "HKLM\SOFTWARE\Rebirth 7\Update\History\%%U" /v Result /d Succeeded /f /reg:64 >nul
  reg add "HKLM\SOFTWARE\Rebirth 7\Update\History\%%U" /v Title /d "Included with Rebirth 7 setup" /f /reg:64 >nul
)
exit /b 0
