@echo off
rem R7-0022 - Rebirth 7 Settings: one place in the Control Panel for everything Rebirth 7.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\RebirthSettings.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthSettings-0022.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '3ADF836C23E09474CFD8EC191C7F18B3901C655BAB61802EFA52876AF22AC3DB') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
del /f /q "%D%\RebirthSettings.old.exe" >nul 2>&1
if exist "%D%\RebirthSettings.exe" move /y "%D%\RebirthSettings.exe" "%D%\RebirthSettings.old.exe" >nul
copy /y "%TEMP%\RebirthSettings.new.exe" "%D%\RebirthSettings.exe" >nul
if errorlevel 1 exit /b 1
del /f /q "%TEMP%\RebirthSettings.new.exe" >nul 2>&1
rem Control Panel item (Appearance and Personalization, and Clock, Language and Region)
set K=HKLM\SOFTWARE\Classes\CLSID\{7E4B1E07-9F0C-4C7A-B1A7-52E8B1E70007}
reg add "%K%" /ve /d "Rebirth 7 Settings" /f >nul
reg add "%K%" /v InfoTip /d "Language, look, updates and extras for Rebirth 7." /f >nul
reg add "%K%" /v System.ApplicationName /d "Rebirth7.Settings" /f >nul
reg add "%K%" /v System.ControlPanel.Category /d "1,6" /f >nul
reg add "%K%\DefaultIcon" /ve /t REG_EXPAND_SZ /d "%%SystemRoot%%\System32\imageres.dll,105" /f >nul
reg add "%K%\Shell\Open\Command" /ve /d "\"%D%\RebirthSettings.exe\"" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ControlPanel\NameSpace\{7E4B1E07-9F0C-4C7A-B1A7-52E8B1E70007}" /ve /d "Rebirth 7 Settings" /f >nul
rem Start menu shortcut for everyone
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:ProgramData+'\Microsoft\Windows\Start Menu\Programs\Rebirth 7 Settings.lnk'); $s.TargetPath=$env:ProgramW6432+'\Rebirth 7\RebirthSettings.exe'; $s.IconLocation=$env:SystemRoot+'\System32\imageres.dll,105'; $s.Save()"
exit /b 0
