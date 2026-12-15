@echo off
rem R7-0007 - Black screen fix: Explorer Guard closes a fighting second explorer.exe, restarts a stuck one,
rem and the Windows 10 explorer backup is renamed so Windows never starts it next to the Windows 7 one.
set G=%ProgramFiles%\Rebirth 7\ExplorerGuard.ps1
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\ExplorerGuard.new.ps1'; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/ExplorerGuard-0007.ps1' -OutFile $t -UseBasicParsing; if ((Get-FileHash $t -Algorithm SHA256).Hash -ne '5F445A0E1D1326A0FF18FAB7987E917C99B7A69EDF8D378609E8A05B7F10CCF8') { throw 'hash mismatch' }; Copy-Item $t $env:G -Force; Remove-Item $t"
if errorlevel 1 exit /b 1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v RebirthExplorerGuard /t REG_SZ /d "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"%G%\"" /f /reg:64 >nul
if exist "%WINDIR%\explorer10\explorer.exe" (
  takeown /f "%WINDIR%\explorer10\explorer.exe" >nul 2>&1
  icacls "%WINDIR%\explorer10\explorer.exe" /grant *S-1-5-32-544:F >nul 2>&1
  ren "%WINDIR%\explorer10\explorer.exe" "explorer10.exe.bak" >nul 2>&1
)
exit /b 0