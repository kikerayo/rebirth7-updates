@echo off
rem R7-0039 - Rebirth Settings: Windows 7 Beta mode (betta fish wallpaper with the Beta watermark, in Look and feel). Just a wallpaper: nothing runs in the background.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0039'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/RebirthSettings-0039.exe' '9F2BD267FE4C6C07579CF82D4ECD999EB34012B53CD693C82BCEDFBC0D491459' 'RebirthSettings.exe'; Get 'files/BetaWallpaper-0039.jpg' '0FB7F6A4C401B4E869554A5401FE35D72C178582D2D8EE20D70D4121AF493AD5' 'BetaWallpaper.jpg'"
if errorlevel 1 exit /b 1
if not exist "%D%\Beta" mkdir "%D%\Beta"
copy /y "%TEMP%\r7-0039\BetaWallpaper.jpg" "%D%\Beta\BetaWallpaper.jpg" >nul || exit /b 1
del /f /q "%D%\RebirthSettings.old.exe" >nul 2>&1
move /y "%D%\RebirthSettings.exe" "%D%\RebirthSettings.old.exe" >nul
copy /y "%TEMP%\r7-0039\RebirthSettings.exe" "%D%\RebirthSettings.exe" >nul || (move /y "%D%\RebirthSettings.old.exe" "%D%\RebirthSettings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0039" >nul 2>&1
exit /b 0