@echo off
rem R7-0006 - Purple shield in Rebirth Update when only Rebirth 7 updates are available.
set RU=%ProgramFiles%\Rebirth 7\RebirthUpdate.exe
set NEW=%TEMP%\RebirthUpdate.new.exe
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate-0006.exe' -OutFile $env:NEW -UseBasicParsing; if ((Get-FileHash $env:NEW -Algorithm SHA256).Hash -ne '034C5416FAA830C0683C7E7CDA3A321FD9F96B70DFCAC49F4425F1B2979C2E2A') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%RU%.old" >nul 2>&1
move /y "%RU%" "%RU%.old" >nul
copy /y "%NEW%" "%RU%" >nul || (move /y "%RU%.old" "%RU%" >nul & exit /b 1)
del /f /q "%NEW%" >nul 2>&1
exit /b 0
