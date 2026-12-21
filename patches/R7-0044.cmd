@echo off
rem R7-0044 - Windows Live Messenger Rebirthed (patcher + bridge to the Rebirth Live server; nothing starts with Windows), Quick Things: Optimixer. Rebirth Settings: dark mode and Aero wallpaper maker.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0044'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0044.exe' '71532191E5A95619D26256A7E8AE560D114D910C8581A5C9BF78321C63414C13' 'QuickThings.exe'; Get 'files/RebirthSettings-0044.exe' 'B9FE9EC6F164D382E6E690FA51416D7313E61E2E6BB4FE12E2D773078EE8F0C1' 'RebirthSettings.exe'; Get 'files/WLMRebirthed-0044.exe' '5A45A633D45719A31D67C78592867271E7BFFE58E4D5D8E05FFA7EB9FF5854F8' 'WLMRebirthed.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\WLM" mkdir "%D%\WLM"
copy /y "%TEMP%\r7-0044\WLMRebirthed.exe" "%D%\WLM\WLMRebirthed.exe" >nul || exit /b 1
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:ProgramData+'\Microsoft\Windows\Start Menu\Programs\Windows Live Messenger Rebirthed.lnk'); $s.TargetPath=$env:ProgramW6432+'\Rebirth 7\WLM\WLMRebirthed.exe'; $s.Save()"
for %%A in (QuickThings RebirthSettings) do (
  del /f /q "%D%\%%A.old.exe" >nul 2>&1
  move /y "%D%\%%A.exe" "%D%\%%A.old.exe" >nul
  copy /y "%TEMP%\r7-0044\%%A.exe" "%D%\%%A.exe" >nul || (move /y "%D%\%%A.old.exe" "%D%\%%A.exe" >nul & exit /b 1)
)
rd /s /q "%TEMP%\r7-0044" >nul 2>&1
exit /b 0