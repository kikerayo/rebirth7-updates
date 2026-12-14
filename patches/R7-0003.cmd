@echo off
rem R7-0003 - Rebirth 7 system information (System Properties / About)
set K=HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation
reg add "%K%" /v Manufacturer /d "Rebirth 7" /f >nul || exit /b 1
reg add "%K%" /v Model /d "Rebirth 7 - Your PC Simplified, One More Time" /f >nul
if exist "%WINDIR%\Setup\Scripts\Rebirth7\oemlogo.bmp" reg add "%K%" /v Logo /d "%WINDIR%\Setup\Scripts\Rebirth7\oemlogo.bmp" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v RegisteredOrganization /d "Rebirth 7" /f >nul
exit /b 0
