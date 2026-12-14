@echo off
rem R7-0001 - Removes leftover Classic 7 readmes and the "Welcome to Classic 7!" shortcut
call :nuke "C:\Classic Files\README.rtf"
call :nuke "C:\Classic Files\PostSetup\Files\README.txt"
call :nuke "C:\Users\Public\Desktop\Welcome to Classic 7!.lnk"
exit /b 0

:nuke
if not exist "%~1" exit /b 0
takeown /f "%~1" /a >nul 2>&1
icacls "%~1" /grant *S-1-5-18:F *S-1-5-32-544:F >nul 2>&1
attrib -r -s -h "%~1" >nul 2>&1
del /f /q "%~1" >nul 2>&1
if exist "%~1" exit 1
exit /b 0
