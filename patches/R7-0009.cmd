@echo off
rem R7-0009 - Turns off the Explorer Guard from R7-0008. It could close a Windows Explorer that was still starting
rem (for example while a display driver installs) and cause the very black screen it was meant to fix.
rem Rebirth 7 goes back to how Classic 7 handles Explorer: Windows starts it once, nobody fights it.
schtasks /delete /tn "Rebirth 7 Explorer Guard" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v RebirthExplorerGuard /f /reg:64 >nul 2>&1
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='powershell.exe'\" | Where-Object { $_.CommandLine -like '*ExplorerGuard*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }" >nul 2>&1
del /f /q "%ProgramFiles%\Rebirth 7\ExplorerGuard.ps1" >nul 2>&1
schtasks /query /tn "Rebirth 7 Explorer Guard" >nul 2>&1 && exit /b 1
exit /b 0
