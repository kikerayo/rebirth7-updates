@echo off
rem R7-0028 - Quick Things: details window for every app, Recent, Popular and Most used pages, and a catalog fix. New gadgets: Rebirth Update and Quick Things (app of the day).
set D=%ProgramW6432%\Rebirth 7
"%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol='Tls12'; $t=$env:TEMP+'\r7-0028'; New-Item -ItemType Directory -Force $t | Out-Null; function Get($u,$h,$n){ Invoke-WebRequest ('https://raw.githubusercontent.com/kikerayo/rebirth7-updates/main/'+$u) -OutFile ($t+'\'+$n) -UseBasicParsing; if ((Get-FileHash ($t+'\'+$n) -Algorithm SHA256).Hash -ne $h) { throw 'hash mismatch' } }; Get 'files/QuickThings-0028.exe' 'D3975B892E43DF7B36D2649EBDD513FE94A34AE0F0302F596F5E302546B0E5B5' 'QuickThings-0028.exe'; Get 'files/RebirthGadgets-0028.zip' '8BB31B498556415E2D32AFE369BB027A937E08EB915EA6B639B1369B368DAAA7' 'gadgets.zip'; Add-Type -AssemblyName System.IO.Compression.FileSystem; $g=$env:ProgramW6432+'\Windows Sidebar\Gadgets'; if (Test-Path $g) { $z=[IO.Compression.ZipFile]::OpenRead($t+'\gadgets.zip'); foreach($e in $z.Entries){ if($e.Name){ $f=Join-Path $g $e.FullName; New-Item -ItemType Directory -Force (Split-Path $f) | Out-Null; [IO.Compression.ZipFileExtensions]::ExtractToFile($e,$f,$true) } }; $z.Dispose() }"
if errorlevel 1 exit /b 1
rem Quick Things may be open: move it aside instead of overwriting it
del /f /q "%D%\QuickThings.old.exe" >nul 2>&1
move /y "%D%\QuickThings.exe" "%D%\QuickThings.old.exe" >nul
copy /y "%TEMP%\r7-0028\QuickThings-0028.exe" "%D%\QuickThings.exe" >nul || (move /y "%D%\QuickThings.old.exe" "%D%\QuickThings.exe" >nul & exit /b 1)
rd /s /q "%TEMP%\r7-0028" >nul 2>&1
exit /b 0