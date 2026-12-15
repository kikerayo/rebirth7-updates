@echo off
rem R7-0001 - Black screen fix: the Explorer Guard now starts as a sign-in task (it used to start from explorer
rem itself, so a stuck explorer never started it) and restarts a stuck explorer by itself.
set G=%ProgramFiles%\Rebirth 7\ExplorerGuard.ps1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\ExplorerGuard.new.ps1'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ExplorerGuard.ps1' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '5F445A0E1D1326A0FF18FAB7987E917C99B7A69EDF8D378609E8A05B7F10CCF8') { throw 'hash mismatch' }; Copy-Item $t $env:G -Force; Remove-Item $t"
if errorlevel 1 exit /b 1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v RebirthExplorerGuard /f /reg:64 >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument ('-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"'+$env:ProgramFiles+'\Rebirth 7\ExplorerGuard.ps1\"'); $t=New-ScheduledTaskTrigger -AtLogOn; $p=New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited; $s=New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 10); Register-ScheduledTask -TaskName 'Rebirth 7 Explorer Guard' -Action $a -Trigger $t -Principal $p -Settings $s -Force" >nul 2>&1
if exist "%WINDIR%\explorer10\explorer.exe" (
  takeown /f "%WINDIR%\explorer10\explorer.exe" >nul 2>&1
  icacls "%WINDIR%\explorer10\explorer.exe" /grant *S-1-5-32-544:F >nul 2>&1
  ren "%WINDIR%\explorer10\explorer.exe" "explorer10.exe.bak" >nul 2>&1
)
exit /b 0