@echo off
rem R7-0045 - WLM Rebirthed: voice calls + Rebirth Live Games. Beta accessories matched to real build 7000 screenshots. Welcome Center (Rebirthed). Nothing starts with Windows.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0045'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/WLMRebirthed-0045.exe' '38C7E17520C188068F4D7276C50D608F2ECD2C9362F4B694AF40F24B119AAFEF' 'WLMRebirthed.exe'; Get 'files/BetaApps-0045.exe' 'C0B97405278B5F3B62CC2C4643FE1BD5C9ADA1DC4C05EC7E189E4DD12D6C4B93' 'BetaApps.exe'; Get 'files/PaintBeta-0045.exe' '007C90183EE554FAA30C92BAA55E3E746CB7199DE0B05B8337CEFF1174D97435' 'PaintBeta.exe'; Get 'files/WelcomeCenter-0045.exe' 'A7D426164B72B99FD010506EF891DFD090A2AFFEEEC78225EFED417D933CF405' 'WelcomeCenter.exe'"
if errorlevel 1 exit /b 1
for %%d in (WLM Beta Welcome) do if not exist "%D%\%%d" mkdir "%D%\%%d"
copy /y "%TEMP%\r7-0045\WLMRebirthed.exe" "%D%\WLM\WLMRebirthed.exe" >nul || exit /b 1
copy /y "%TEMP%\r7-0045\BetaApps.exe" "%D%\Beta\BetaApps.exe" >nul || exit /b 1
copy /y "%TEMP%\r7-0045\PaintBeta.exe" "%D%\Beta\PaintBeta.exe" >nul || exit /b 1
copy /y "%TEMP%\r7-0045\WelcomeCenter.exe" "%D%\Welcome\WelcomeCenter.exe" >nul || exit /b 1
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut($env:ProgramData+'\Microsoft\Windows\Start Menu\Programs\Welcome Center.lnk'); $s.TargetPath=$env:ProgramW6432+'\Rebirth 7\Welcome\WelcomeCenter.exe'; $s.IconLocation=$env:WINDIR+'\System32\imageres.dll,104'; $s.Save()"
rd /s /q "%TEMP%\r7-0045" >nul 2>&1
exit /b 0