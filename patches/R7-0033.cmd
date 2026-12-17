@echo off
rem R7-0033 - New icon for Rebirth update files (.rup and .ruup).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0033'; New-Item -ItemType Directory -Force $t | Out-Null; Invoke-WebRequest 'https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/files/rupdate-0033.ico' -OutFile ($t+'\rupdate.ico') -UseBasicParsing; if ((Get-FileHash ($t+'\rupdate.ico') -Algorithm SHA256).Hash -ne '8E8299E70661E79DA4F34B5B2383FD40515B69B75DFC63406E2D54A5E9B858CC') { throw 'hash mismatch' }"
if errorlevel 1 exit /b 1
copy /y "%TEMP%\r7-0033\rupdate.ico" "%D%\rupdate.ico" >nul || exit /b 1
reg add "HKLM\SOFTWARE\Classes\Rebirth7.UpdatePackage\DefaultIcon" /ve /d "\"%D%\rupdate.ico\",0" /f >nul
reg add "HKLM\SOFTWARE\Classes\Rebirth7.UpdateBundle\DefaultIcon" /ve /d "\"%D%\rupdate.ico\",0" /f >nul
rem tell Explorer the file icons changed (no restart needed)
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "Add-Type -Namespace R7 -Name S -MemberDefinition '[DllImport(\"shell32.dll\")] public static extern void SHChangeNotify(int e,int f,System.IntPtr a,System.IntPtr b);'; [R7.S]::SHChangeNotify(0x08000000,0,[IntPtr]::Zero,[IntPtr]::Zero)"
rd /s /q "%TEMP%\r7-0033" >nul 2>&1
exit /b 0