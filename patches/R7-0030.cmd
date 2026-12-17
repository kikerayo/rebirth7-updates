@echo off
rem R7-0030 - ReDefender: a light antivirus (ClamAV engine) that only scans when you ask, never touches Rebirth 7 or Classic 7, and adds "Scan with ReDefender" to the right-click menu. Quick Things: install everything games need in one click.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0030'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/ReDefender-0030.exe' '88DFAECC54935CD135D68913920910730206C1413B3774AB51C5FB47C95301BB' 'ReDefender.exe'; Get 'files/QuickThings-0030.exe' 'A5C1794D276C53D1EF13629810BA1B5DA48FF058D39E4B99E89D9D1C79341C2E' 'QuickThings.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\ReDefender" mkdir "%D%\ReDefender"
del /f /q "%D%\ReDefender\ReDefender.old.exe" >nul 2>&1
if exist "%D%\ReDefender\ReDefender.exe" move /y "%D%\ReDefender\ReDefender.exe" "%D%\ReDefender\ReDefender.old.exe" >nul
copy /y "%TEMP%\r7-0030\ReDefender.exe" "%D%\ReDefender\ReDefender.exe" >nul || exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0030\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rem engine and definitions live here; every user may update them
if not exist "%ProgramData%\Rebirth 7\ReDefender" mkdir "%ProgramData%\Rebirth 7\ReDefender"
icacls "%ProgramData%\Rebirth 7\ReDefender" /grant *S-1-5-32-545:(OI)(CI)M >nul
rem right-click menu: Scan with ReDefender (files, folders, drives)
set V=Scan with ReDefender
reg query "HKCU\Software\Rebirth 7" /v Language 2>nul | find /i " es" >nul && set V=Analizar con ReDefender
for %%K in ("*" "Directory" "Drive") do (
  reg add "HKLM\SOFTWARE\Classes\%%~K\shell\ReDefender" /v MUIVerb /d "%V%" /f >nul
  reg add "HKLM\SOFTWARE\Classes\%%~K\shell\ReDefender" /v Icon /d "\"%D%\ReDefender\ReDefender.exe\",0" /f >nul
  reg add "HKLM\SOFTWARE\Classes\%%~K\shell\ReDefender\command" /ve /d "\"%D%\ReDefender\ReDefender.exe\" --scan \"%%1\"" /f >nul
)
rem Start menu shortcut
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:ProgramData+'\Microsoft\Windows\Start Menu\Programs\ReDefender.lnk'); $s.TargetPath=$env:ProgramW6432+'\Rebirth 7\ReDefender\ReDefender.exe'; $s.Description='ReDefender'; $s.Save()"
rd /s /q "%TEMP%\r7-0030" >nul 2>&1
exit /b 0