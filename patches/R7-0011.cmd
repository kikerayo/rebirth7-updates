@echo off
rem R7-0011 - Removes the broken "Microsoft Edge" shortcut ("Class not registered") and Edge's first-logon setup.
rem Classic 7 removes Edge, but Windows still ran its setup at logon, which could hold the desktop back.
reg add "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v CreateDesktopShortcutDefault /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "CreateDesktopShortcut{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}" /t REG_DWORD /d 0 /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Active Setup\Installed Components\{9459C573-B17A-45AE-9F64-1857B5D58CEE}" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\WOW6432Node\Microsoft\Active Setup\Installed Components\{9459C573-B17A-45AE-9F64-1857B5D58CEE}" /f >nul 2>&1
del /f /q "%PUBLIC%\Desktop\Microsoft Edge.lnk" >nul 2>&1
for /d %%U in ("%SystemDrive%\Users\*") do (
  del /f /q "%%~U\Desktop\Microsoft Edge.lnk" >nul 2>&1
  del /f /q "%%~U\AppData\Roaming\Microsoft\Internet Explorer\Quick Launch\Microsoft Edge.lnk" >nul 2>&1
  del /f /q "%%~U\AppData\Roaming\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\Microsoft Edge.lnk" >nul 2>&1
)
if exist "%PUBLIC%\Desktop\Microsoft Edge.lnk" exit /b 1
exit /b 0
