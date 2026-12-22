@echo off
rem R7-0047 - Accuracy Changes: adds the safe Windhawk mods, asks if the PC is ok (no answer = undo); the risky ones are optional. Windhawk loads the mods when it starts.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0047'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/AccuracyChanges-0047.exe' '8C8DE227425427277D201463BBFE6140B5494CE677EA4BF51F0955257768C956' 'AccuracyChanges.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\Accuracy" mkdir "%D%\Accuracy"
copy /y "%TEMP%\r7-0047\AccuracyChanges.exe" "%D%\Accuracy\AccuracyChanges.exe" >nul || exit /b 1
rd /s /q "%TEMP%\r7-0047" >nul 2>&1
start "" "%D%\Accuracy\AccuracyChanges.exe" --auto
exit /b 0
