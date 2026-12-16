@echo off
rem R7-0013 - Rebirth Update can install .rup update packages (Rebirth 7's version of Windows .msu files):
rem double-click a .rup file to install it, even without internet.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\RebirthUpdate.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthUpdate-0013.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '8F595EB2E81D493F327B29EAC770BCB6461AB36F85591BDB76C0E5D8BB9C926B') { throw 'hash mismatch' }"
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
rem .rup files open with Rebirth Update
reg add "HKLM\SOFTWARE\Classes\.rup" /ve /d "Rebirth7.UpdatePackage" /f >nul
reg add "HKLM\SOFTWARE\Classes\Rebirth7.UpdatePackage" /ve /d "Rebirth 7 Update Package" /f >nul
reg add "HKLM\SOFTWARE\Classes\Rebirth7.UpdatePackage\DefaultIcon" /ve /d "\"%D%\RebirthUpdate.exe\",0" /f >nul
reg add "HKLM\SOFTWARE\Classes\Rebirth7.UpdatePackage\shell\open\command" /ve /d "\"%D%\RebirthUpdate.exe\" \"%%1\"" /f >nul
exit /b 0
