@echo off
rem R7-0046 - Rebirth 7 Feedback app and Quick Things: Quick Fixes page (common repairs, firewall page with undo). ReDefender: optional AI opinion about a file, off by default. Changes nothing by itself.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0046'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0046.exe' 'BBC56577CF6CC7251EDFFC7009C693ABB6FCE48A307EB9831A2BF803D7052783' 'QuickThings.exe'; Get 'files/RebirthFeedback-0046.exe' '8A6885C7AFAB61DADDBDA5710A2E29DAAAA8F414E208D16A65B08D7420117DD4' 'RebirthFeedback.exe'; Get 'files/ReDefender-0046.exe' '67F917696B5FFFAB98A4AAFB1A0AAEDDED7ECCF3924D9C562975F98B183F046A' 'ReDefender.exe'"
if errorlevel 1 exit /b 1
copy /y "%TEMP%\r7-0046\RebirthFeedback.exe" "%D%\RebirthFeedback.exe" >nul || exit /b 1
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:ProgramData+'\Microsoft\Windows\Start Menu\Programs\Rebirth 7 Feedback.lnk'); $s.TargetPath=$env:ProgramW6432+'\Rebirth 7\RebirthFeedback.exe'; $s.Save()"
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0046\QuickThings.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
if not exist "%D%\ReDefender" mkdir "%D%\ReDefender"
del /f /q "%D%\ReDefender\ReDefender.old.exe" >nul 2>&1
if exist "%D%\ReDefender\ReDefender.exe" move /y "%D%\ReDefender\ReDefender.exe" "%D%\ReDefender\ReDefender.old.exe" >nul
copy /y "%TEMP%\r7-0046\ReDefender.exe" "%D%\ReDefender\ReDefender.exe" >nul || (move /y "%D%\ReDefender\ReDefender.old.exe" "%D%\ReDefender\ReDefender.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0046" >nul 2>&1
exit /b 0
