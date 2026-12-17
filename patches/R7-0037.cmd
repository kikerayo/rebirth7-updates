@echo off
rem R7-0037 - Quick Things: new Store apps page. Microsoft Store apps (UWP/MSIX, like Claude) open from Quick Things or from desktop shortcuts it makes, without the Windows 7 Explorer.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0037'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0037.exe' 'D74A3F51E63E2BEC04B9D24A8A86138B5CB814F25F6BB39162B58670A71CD365' 'QuickThings.exe'; Get 'files/StoreLaunch-0037.exe' '3D8EA3FB8D4B23C1C7F4FA65BD4A109C69C635401272EBA526400585DBDFA4CA' 'StoreLaunch.exe'"
if errorlevel 1 exit /b 1
copy /y "%TEMP%\r7-0037\StoreLaunch.exe" "%D%\StoreLaunch.exe" >nul || exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0037\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0037" >nul 2>&1
exit /b 0