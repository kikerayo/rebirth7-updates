@echo off
rem R7-0051 - Ultra Accuracy Update: visible logo on the System page, and Default Programs also works with programs installed for one user. Explained in UltraAccuracy.ps1 (-Undo puts both back).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0051'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/UltraAccuracy-0051.ps1' '924D272B8692563C6048602E3FB217BE820769163F11DB7D980473ED8FD7C772' 'UltraAccuracy.ps1'; Get 'files/oemlogo-0051.bmp' '9ACBBAD8D4D82607622C688E66C7691DD957D7807EDEA83F23ABA097C5E96F34' 'oemlogo.bmp'"
if errorlevel 1 exit /b 1
if not exist "%D%\Accuracy" mkdir "%D%\Accuracy"
copy /y "%TEMP%\r7-0051\UltraAccuracy.ps1" "%D%\Accuracy\UltraAccuracy.ps1" >nul || exit /b 1
copy /y "%TEMP%\r7-0051\oemlogo.bmp" "%D%\Accuracy\oemlogo.bmp" >nul || exit /b 1
rd /s /q "%TEMP%\r7-0051" >nul 2>&1
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%D%\Accuracy\UltraAccuracy.ps1"
exit /b %errorlevel%
