@echo off
rem R7-0018 - Internet ReExplorer can download files: IE8 "File Download" box (Open / Save / Save as) and View Downloads (Ctrl+J).
set D=%ProgramW6432%\Rebirth 7\ReExplorer
if not exist "%D%\ReExplorer.exe" exit /b 0
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\ReExplorer.new.dll'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ReExplorer-0018.dll' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne 'CD79B1B411A73BDD940AEB4B4F6FEAD0011FFA0C83990F6944986DB538235425') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
rem ReExplorer may be open: move the old file aside instead of overwriting it
del /f /q "%D%\ReExplorer.old.dll" >nul 2>&1
move /y "%D%\ReExplorer.dll" "%D%\ReExplorer.old.dll" >nul
copy /y "%TEMP%\ReExplorer.new.dll" "%D%\ReExplorer.dll" >nul
if errorlevel 1 (
  move /y "%D%\ReExplorer.old.dll" "%D%\ReExplorer.dll" >nul
  exit /b 1
)
del /f /q "%TEMP%\ReExplorer.new.dll" >nul 2>&1
exit /b 0