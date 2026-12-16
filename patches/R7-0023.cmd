@echo off
rem R7-0023 - Languages: Quick Things, Rebirth Update, Internet ReExplorer and the emoji panel follow the language chosen in Rebirth 7 Settings (English, Spanish, Alien).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0023'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0023.exe' '853FCDC423F8C6F5CDC198C588DA3A34EEE8BF002E27E600029F9EA3F6A1B122' 'QuickThings-0023.exe'; Get 'files/RebirthUpdate-0023.exe' 'D2FD4D747DE97DF0EE1C700059887E9E834C579199E5761502A5267025DE415E' 'RebirthUpdate-0023.exe'; Get 'files/RebirthEmoji-0023.exe' '14FB75EE0B3552BFB85885F834DD3496C6F8B11A2D781C986E5694C09DCF9321' 'RebirthEmoji-0023.exe'; Get 'files/ReExplorer-0023.dll' '945231DE61D96B408CAAEE75B215907E1C5E95ADE0BD0C51B241718530BA5B29' 'ReExplorer-0023.dll'"
if errorlevel 1 exit /b 1
rem the programs may be open: move them aside instead of overwriting them
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0023\QuickThings-0023.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
del /f /q "%D%\RebirthUpdate.old.exe" >nul 2>&1
move /y "%D%\RebirthUpdate.exe" "%D%\RebirthUpdate.old.exe" >nul
copy /y "%TEMP%\r7-0023\RebirthUpdate-0023.exe" "%D%\RebirthUpdate.exe" >nul || (move /y "%D%\RebirthUpdate.old.exe" "%D%\RebirthUpdate.exe" >nul & exit /b 1)
del /f /q "%D%\RebirthEmoji.old.exe" >nul 2>&1
move /y "%D%\RebirthEmoji.exe" "%D%\RebirthEmoji.old.exe" >nul
copy /y "%TEMP%\r7-0023\RebirthEmoji-0023.exe" "%D%\RebirthEmoji.exe" >nul || (move /y "%D%\RebirthEmoji.old.exe" "%D%\RebirthEmoji.exe" >nul & exit /b 1)
del /f /q "%D%\ReExplorer\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer\ReExplorer.dll" "%D%\ReExplorer\ReExplorer.old.dll" >nul
copy /y "%TEMP%\r7-0023\ReExplorer-0023.dll" "%D%\ReExplorer\ReExplorer.dll" >nul || (move /y "%D%\ReExplorer\ReExplorer.old.dll" "%D%\ReExplorer\ReExplorer.dll" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0023" >nul 2>&1
exit /b 0
