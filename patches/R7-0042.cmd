@echo off
rem R7-0042 - Windows 7 Beta accessories (Rebirthed): remakes of Paint, Calculator, Sticky Notes and Snipping Tool from build 7000. They appear in the Start menu while Windows 7 Beta mode is on. Not Microsoft's originals.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0042'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/RebirthSettings-0042.exe' '7B44928B6BE62474EF1DF1D50928811300197235237A3893D3D71B7EBAAFABFA' 'RebirthSettings.exe'; Get 'files/PaintBeta-0042.exe' '5A62E59FE080A998EE61A16CEE5D4590DEEC27A2CB33C02C9B019F78F91C202E' 'PaintBeta.exe'; Get 'files/BetaApps-0042.exe' 'EA699C0015642FFB430009FD982302E44FB67983EA6224B202D5181FB9D408E6' 'BetaApps.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\Beta" mkdir "%D%\Beta"
copy /y "%TEMP%\r7-0042\PaintBeta.exe" "%D%\Beta\PaintBeta.exe" >nul || exit /b 1
copy /y "%TEMP%\r7-0042\BetaApps.exe" "%D%\Beta\BetaApps.exe" >nul || exit /b 1
del /f /q "%D%\RebirthSettings.old.exe" >nul 2>&1
move /y "%D%\RebirthSettings.exe" "%D%\RebirthSettings.old.exe" >nul
copy /y "%TEMP%\r7-0042\RebirthSettings.exe" "%D%\RebirthSettings.exe" >nul || (move /y "%D%\RebirthSettings.old.exe" "%D%\RebirthSettings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0042" >nul 2>&1
exit /b 0