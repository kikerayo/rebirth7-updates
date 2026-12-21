@echo off
rem R7-0043 - Quick Things (Rebirth Store): desktop pet (Shinami Saisei / Nanami), About Windows (rwinver), Windows version per app. Rebirth Settings: Our promise page and thanks. ReDefender: Shields tab (Anti Remote Control, Anti Copy Paste, ransomware guard). Nothing starts with Windows.
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0043'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0043.exe' '1BF42C42055E04760C8063441F7083FEEB7ED74779793A9D8D3ED4613A0D350D' 'QuickThings.exe'; Get 'files/RebirthSettings-0043.exe' '152A7D18EEBF3CEFECC07EE1393261E87094D0A89B4D6EDF1028018FED9D5999' 'RebirthSettings.exe'; Get 'files/RebirthPet-0043.exe' '0671286E15875C1A0010015FAB28FCD4BCA7A4E6C180439B79C3594FA4870B14' 'RebirthPet.exe'; Get 'files/Pet-shinami-0043.png' '6D2FF8442DB1140697E4686129E6E58EB0463F9E0C3ADBA6F66E550044586B14' 'shinami.png'; Get 'files/Pet-nanami-0043.png' 'FD98C25A631082981DA51F00D4F9EF7AD1B852047534347463E8BB2AF1CEFDEE' 'nanami.png'; Get 'files/Pet-hamburguesa-0043.png' '9DB9F87109E87FAD08CC6A73559A08E36C78A8DF1CE293DABA228F11F2E76DB3' 'hamburguesa.png'; Get 'files/rwinver-0043.exe' '6086521466329C380174F37E681AA182AC4C3AB6FC88677BC3AA75663DBBF5D8' 'rwinver.exe'; Get 'files/rwinver-logo-0043.png' '6ECCE2366EC439288AC6FB4A47A1B23423540F440285B8925F8E12C45B6B7451' 'RebirthLogo.png'; Get 'files/ReDefender-0043.exe' 'DE1114D76EBF455CE03483241D4D24ABDAF9BDCE1F74734BAE40C860B6886342' 'ReDefender.exe'"
if errorlevel 1 exit /b 1
if not exist "%D%\Pets" mkdir "%D%\Pets"
if not exist "%D%\rwinver" mkdir "%D%\rwinver"
copy /y "%TEMP%\r7-0043\RebirthPet.exe" "%D%\RebirthPet.exe" >nul || exit /b 1
for %%P in (shinami nanami hamburguesa) do copy /y "%TEMP%\r7-0043\%%P.png" "%D%\Pets\%%P.png" >nul || exit /b 1
copy /y "%TEMP%\r7-0043\rwinver.exe" "%D%\rwinver\rwinver.exe" >nul || exit /b 1
copy /y "%TEMP%\r7-0043\RebirthLogo.png" "%D%\rwinver\RebirthLogo.png" >nul || exit /b 1
if not exist "%D%\ReDefender" mkdir "%D%\ReDefender"
del /f /q "%D%\ReDefender\ReDefender.old.exe" >nul 2>&1
if exist "%D%\ReDefender\ReDefender.exe" move /y "%D%\ReDefender\ReDefender.exe" "%D%\ReDefender\ReDefender.old.exe" >nul
copy /y "%TEMP%\r7-0043\ReDefender.exe" "%D%\ReDefender\ReDefender.exe" >nul || exit /b 1
for %%A in (QuickThings RebirthSettings) do (
  del /f /q "%D%\%%A.old.exe" >nul 2>&1
  move /y "%D%\%%A.exe" "%D%\%%A.old.exe" >nul
  copy /y "%TEMP%\r7-0043\%%A.exe" "%D%\%%A.exe" >nul || (move /y "%D%\%%A.old.exe" "%D%\%%A.exe" >nul & exit /b 1)
)
rd /s /q "%TEMP%\r7-0043" >nul 2>&1
exit /b 0