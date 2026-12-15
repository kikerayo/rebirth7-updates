@echo off
rem R7-0010 - Rebirth Update can now show notices from the Rebirth 7 team (for example when a new ISO is out).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\RebirthUpdate.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne 'F471712E1D398ECA782EC7D7EE5EFCD445126230082AD27B033CC5152976DC17') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
rem The running RebirthUpdate.exe can be renamed but not overwritten, so move it aside first.
del /f /q "%D%\RebirthUpdate.old.exe" >nul 2>&1
move /y "%D%\RebirthUpdate.exe" "%D%\RebirthUpdate.old.exe" >nul
copy /y "%TEMP%\RebirthUpdate.new.exe" "%D%\RebirthUpdate.exe" >nul
if errorlevel 1 (
  move /y "%D%\RebirthUpdate.old.exe" "%D%\RebirthUpdate.exe" >nul
  exit /b 1
)
del /f /q "%TEMP%\RebirthUpdate.new.exe" >nul 2>&1
exit /b 0
