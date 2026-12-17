@echo off
rem R7-0038 - Quick Things: Title Bar Changer (with a red warning) Rebirthed screen savers (remakes that work without 3D acceleration) and a community gadget catalog.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0038'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0038.exe' '246503A96181210E679810A412319CA82A8A09B04C9A97F5AE19B22404C7CD6C' 'QuickThings.exe'; Get 'files/tbfix-x64-0038.dll' 'DC8EEED2D3B859F190A38D6BAB3F325315552BED293E2533B2B1AA6C0F9F0E45' 'tbfix-x64.dll'; Get 'files/tbfix-x86-0038.dll' '8FCBB8A94D625B64410E8C8EB0059640FBA62916B4592B8A5E69E755B25BCF76' 'tbfix-x86.dll'; Get 'files/tbinject-x64-0038.exe' '33749923A3C08EB53D3C77E6A654EA6CA01710A89C5B34AB61202EA9614BC594' 'tbinject-x64.exe'; Get 'files/tbinject-x86-0038.exe' 'EEEB62BCA4E217E0E08EE79EF77F2FB9152D2F851DAD240A32A03E5B3EBD1EFC' 'tbinject-x86.exe'; Get 'files/RebirthSaver-0038.exe' '503B2AAC2E9D3DB844322331301D346D94E2062E1C017317A9D61D7E4A70B389' 'RebirthSaver.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\TitleBar" mkdir "%D%\TitleBar"
if not exist "%D%\Savers" mkdir "%D%\Savers"
copy /y "%TEMP%\r7-0038\RebirthSaver.exe" "%D%\Savers\RebirthSaver.exe" >nul || exit /b 1
for %%f in (tbfix-x64.dll tbfix-x86.dll tbinject-x64.exe tbinject-x86.exe) do copy /y "%TEMP%\r7-0038\%%f" "%D%\TitleBar\%%f" >nul || exit /b 1
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0038\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0038" >nul 2>&1
exit /b 0