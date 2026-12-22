@echo off
rem R7-0049 - Windows Live Messenger Rebirthed: Messenger turns on the Rebirth Live bridge by itself, from any shortcut, and it stops when Messenger closes. Nothing starts with Windows.
set D=%ProgramW6432%\Rebirth 7\WLM
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0049'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/WLMRebirthed-0049.exe' 'A14D4942172DDA471289091135FD36244EA8DD1E5A74CB7088CEC843982B1B0A' 'WLMRebirthed.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%" mkdir "%D%"
del /f /q "%D%\WLMRebirthed.old.exe" >nul 2>&1
if exist "%D%\WLMRebirthed.exe" move /y "%D%\WLMRebirthed.exe" "%D%\WLMRebirthed.old.exe" >nul
copy /y "%TEMP%\r7-0049\WLMRebirthed.exe" "%D%\WLMRebirthed.exe" >nul || (move /y "%D%\WLMRebirthed.old.exe" "%D%\WLMRebirthed.exe" >nul & exit /b 1)
rem only if Messenger was already patched; otherwise this does nothing
start "" /wait "%D%\WLMRebirthed.exe" --refresh
if errorlevel 1 (move /y "%D%\WLMRebirthed.old.exe" "%D%\WLMRebirthed.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0049" >nul 2>&1
exit /b 0
