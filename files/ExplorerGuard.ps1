# Rebirth 7 Explorer Guard (runs at every sign-in, exits once the taskbar is up)
# Black screen fixes:
#  - two explorer.exe and no taskbar -> close the bad one (Windows 10 one first, otherwise the newest)
#  - one explorer.exe and no taskbar -> restart it (up to 2 times)
#  - no explorer.exe                 -> start one
Add-Type 'using System;using System.Runtime.InteropServices;public class R7W{[DllImport("user32.dll")]public static extern IntPtr FindWindow(string c,string n);}'
function Get-Major($p) { try { $p.MainModule.FileVersionInfo.FileMajorPart } catch { 0 } }
$seven = (Get-Item "$env:WINDIR\explorer.exe").VersionInfo.FileMajorPart -eq 6
$seen = 0; $noTray = 0; $restarts = 0
for ($i = 0; $i -lt 90; $i++) {
    Start-Sleep -Seconds 2
    $e = @(Get-Process explorer -ErrorAction SilentlyContinue)
    # Windows 7 desktop installed: a Windows 10 explorer is always the bad one
    if ($seven) { $e | Where-Object { (Get-Major $_) -ge 10 } | Stop-Process -Force -ErrorAction SilentlyContinue }
    if ([R7W]::FindWindow('Shell_TrayWnd', $null) -ne [IntPtr]::Zero) { $noTray = 0; if (++$seen -ge 3) { break } else { continue } }
    $seen = 0; $noTray++
    $e = @(Get-Process explorer -ErrorAction SilentlyContinue)
    if ($e.Count -ge 2 -and $noTray -ge 4) {
        $e | Sort-Object StartTime | Select-Object -Skip 1 | Stop-Process -Force -ErrorAction SilentlyContinue
        $noTray = 0
    }
    elseif ($e.Count -eq 1 -and $noTray -ge 10 -and $restarts -lt 2) {
        # one explorer but still no taskbar after ~20 s: restart it
        $restarts++
        $e | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
        if (-not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Process "$env:WINDIR\explorer.exe" }
        $noTray = 0
    }
    elseif ($e.Count -eq 0 -and $noTray -ge 5) { Start-Process "$env:WINDIR\explorer.exe"; $noTray = 0 }
}
