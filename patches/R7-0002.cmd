@echo off
rem R7-0002 - Unbranded Boot: hides the Windows 10 logo and spinner while starting up
dism /online /enable-feature /featurename:Client-EmbeddedBootExp /all /norestart /quiet
if errorlevel 3010 goto bcd
if errorlevel 1 exit /b 1
:bcd
bcdedit /set {globalsettings} bootuxdisabled on >nul || exit /b 1
exit /b 0
