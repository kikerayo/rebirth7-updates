@echo off
rem R7-0015 - Aero emoji panel: Win + . (or Win + ;) opens emojis again (Explorer 7 doesn't handle that shortcut).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\RebirthEmoji.new.exe'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/RebirthEmoji-0015.exe' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '818B61F00F50652D4EE291A9EC86A6796532D1004CD05B24F3C58460BCD76F89') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
taskkill /f /im RebirthEmoji.exe >nul 2>&1
copy /y "%TEMP%\RebirthEmoji.new.exe" "%D%\RebirthEmoji.exe" >nul
if errorlevel 1 exit /b 1
del /f /q "%TEMP%\RebirthEmoji.new.exe" >nul 2>&1
rem Start with every user's sign-in
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v RebirthEmoji /d "\"%D%\RebirthEmoji.exe\"" /f >nul
rem Start it now for the signed-in user (not elevated, so it works in every window)
"%WINDIR%\explorer.exe" "%D%\RebirthEmoji.exe"
exit /b 0
