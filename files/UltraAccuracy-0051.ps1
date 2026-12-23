# R7-0051 - Ultra Accuracy Update. Run by Rebirth Update as administrator.
#  1. Logo on the System page: the old one was drawn white on white. Only replaced if it is still Rebirth's old one.
#  2. Default Programs: Classic 7's Windhawk mod "Restore Default Programs CPL Functionality" (by repensky) only looked at programs
#     installed for the whole PC, so programs installed for one user could not be made default. This edits and compiles the copy
#     that is already on this PC. The author's code is not in this file, and Windhawk's service and exclusions are not touched.
# -Undo puts both back.
param([switch]$Undo, [string]$TestRoot)   # -TestRoot: tests only (a folder and HKCU instead of the real places)
$ErrorActionPreference = 'Stop'
$id = 'local@sud-1607-fix'
$orig = 'D3545FCA403AE27958809A254ACBF9D530D278B9B5777F541D935C2C797D5D1D'; $fixed = '91AC9019CEF2F37CF6E56CB4A4A602AB0AE428B9675C549AD38EE61152C51122'; $oldLogo = '819D7F1FBF5A9AA23C56B76E3E978F296BEF140C21C69E0ADD763E003943A8AB'
$win = $env:WINDIR; $data = "$env:ProgramData\Windhawk"; $keep = "$env:ProgramData\Rebirth 7\UltraAccuracy"
$hive = 'LocalMachine'; $modKey = "SOFTWARE\Windhawk\Engine\Mods\$id"; $stateKey = 'SOFTWARE\Rebirth 7\UltraAccuracy'
if ($TestRoot) { $win = "$TestRoot\win"; $data = "$TestRoot\wh"; $keep = "$TestRoot\keep"; $hive = 'CurrentUser'; $modKey = "SOFTWARE\Rebirth 7\TestUltra\Mod"; $stateKey = 'SOFTWARE\Rebirth 7\TestUltra\State' }
$reg = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hive, 'Registry64')
$u8 = New-Object Text.UTF8Encoding $false
$src = "$data\ModsSource\$id.wh.cpp"; $mods = "$data\Engine\Mods\64"; $logo = "$win\Setup\Scripts\Rebirth7\oemlogo.bmp"
New-Item -ItemType Directory -Force $keep | Out-Null

function Get-TextHash([string]$t) { $s = [Security.Cryptography.SHA256]::Create(); ([BitConverter]::ToString($s.ComputeHash($u8.GetBytes($t)))) -replace '-', '' }
function Get-Shell { @(Get-Process explorer -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Id) }
# switches the mod off, gives it time to unload, and switches it on with the other file
function Switch-Mod($dll, $version, $text) {
	$k = $reg.OpenSubKey($modKey, $true); $was = $k.GetValue('Disabled', 0)
	try {
		$k.SetValue('Disabled', 1, 'DWord'); if (!$TestRoot) { Start-Sleep 4 }
		[IO.File]::WriteAllText($src, $text, $u8)
		$k.SetValue('LibraryFileName', $dll); $k.SetValue('Version', $version)
	} finally { $k.SetValue('Disabled', $was, 'DWord'); $k.Close() }
}
function Undo-Mod {
	if (!(Test-Path "$keep\mod.txt")) { return }
	$old = [IO.File]::ReadAllLines("$keep\mod.txt")
	if (Test-Path "$mods\$($old[0])") { Switch-Mod $old[0] $old[1] ([IO.File]::ReadAllText("$keep\mod.cpp")) }
	Remove-Item "$keep\mod.txt", "$keep\mod.cpp"
}

if ($Undo) {
	if (Test-Path "$keep\oemlogo.bmp") { Move-Item "$keep\oemlogo.bmp" $logo -Force }
	Undo-Mod; exit 0
}

# 1. logo
if ((Test-Path $logo) -and (Get-FileHash $logo).Hash -eq $oldLogo) {
	Copy-Item $logo "$keep\oemlogo.bmp" -Force; Copy-Item "$PSScriptRoot\oemlogo.bmp" $logo -Force; 'logo: changed'
} else { 'logo: left as it is' }

# 2. Default Programs
$k = $reg.OpenSubKey($modKey)
if (!$k -or !(Test-Path $src)) { 'mod: not on this PC'; exit 0 }
$dll = $k.GetValue('LibraryFileName'); $ver = $k.GetValue('Version'); $k.Close()
$raw = [IO.File]::ReadAllText($src); $t = $raw.Replace("`r`n", "`n")
if ((Get-TextHash $t) -ne $orig) { 'mod: another version, left as it is'; exit 0 }
$st = $reg.CreateSubKey($stateKey); if ($st.GetValue('ModFailed')) { 'mod: did not work here before, left as it is'; exit 0 }

$helper = @'
// Rebirth 7: programs installed for one user only (Helium, Chrome per user...) are registered in HKCU, not in HKLM.
static bool OpenAppCapabilities(LPCWSTR pszAppName, HKEY* phCap)
{
    for (HKEY root : { HKEY_LOCAL_MACHINE, HKEY_CURRENT_USER }) {
        WCHAR szCapPath[1024] = {};
        DWORD cbPath = sizeof(szCapPath);
        if (RegGetValueW(root, L"SOFTWARE\\RegisteredApplications", pszAppName, RRF_RT_REG_SZ,
                         nullptr, szCapPath, &cbPath) == ERROR_SUCCESS &&
            RegOpenKeyExW(root, szCapPath, 0, KEY_READ, phCap) == ERROR_SUCCESS)
            return true;
    }
    return false;
}


'@.Replace("`r`n", "`n")
$rx = New-Object Text.RegularExpressions.Regex '    HKEY hRegApps = nullptr;\n.*?    HKEY hCap = nullptr;\n    if \(RegOpenKeyExW\(HKEY_LOCAL_MACHINE, szCapPath, 0, KEY_READ, &hCap\) != ERROR_SUCCESS\)\n', 'Singleline'
$t = $rx.Replace($t, "    HKEY hCap = nullptr;`n    if (!OpenAppCapabilities(pszAppName, &hCap))`n")
$t = $t.Insert($t.IndexOf('static HRESULT SetAllDefaultsForApp('), $helper).Replace('// @version         1.0.1', '// @version         1.0.1.1')
if ((Get-TextHash $t) -ne $fixed) { throw 'the edited mod is not the expected one' }

$wh = "$env:ProgramW6432\Windhawk"
$engine = [regex]::Match([IO.File]::ReadAllText("$wh\windhawk.ini"), '(?m)^EnginePath=(.+?)\s*$').Groups[1].Value
$cpp = "$keep\new.cpp"; [IO.File]::WriteAllText($cpp, $t, $u8)
$new = "${id}_1.0.1.1_$(Get-Random -Minimum 100000 -Maximum 999999).dll"
$a = '-std=c++23', '-O2', '-shared', '-DUNICODE', '-D_UNICODE', '-DWINVER=0x0A00', '-D_WIN32_WINNT=0x0A00', '-D_WIN32_IE=0x0A00', '-DNTDDI_VERSION=0x0A000008', '-D__USE_MINGW_ANSI_STDIO=0', '-DWH_MOD',
	('-DWH_MOD_ID=L\"' + $id + '\"'), '-DWH_MOD_VERSION=L\"1.0.1.1\"', "$wh\$engine\64\windhawk.lib", '-x', 'c++', $cpp, '-include', 'windhawk_api.h', '-target', 'x86_64-w64-mingw32', '-Wl,--export-all-symbols', '-o', "$mods\$new", '-lole32', '-lshell32', '-lshlwapi', '-luuid', '-lcomctl32'
$p = Start-Process "$wh\Compiler\bin\clang++.exe" -ArgumentList (($a | ForEach-Object { if ($_ -match ' ') { '"' + $_ + '"' } else { $_ } }) -join ' ') -WorkingDirectory "$wh\Compiler" -WindowStyle Hidden -PassThru -Wait -RedirectStandardError "$keep\compile.log"
Remove-Item $cpp
if ($p.ExitCode -ne 0 -or !(Test-Path "$mods\$new")) { throw "the mod did not compile, see $keep\compile.log" }

[IO.File]::WriteAllText("$keep\mod.cpp", $raw, $u8); [IO.File]::WriteAllLines("$keep\mod.txt", [string[]]($dll, $ver))
$before = Get-Shell
Switch-Mod $new '1.0.1.1' $t.Replace("`n", "`r`n")
if (!$TestRoot) { Start-Sleep 12 }
if ($env:R7_TEST_CRASH -or ($before | Where-Object { $_ -notin (Get-Shell) } | Select-Object -First 1)) {
	# Explorer closed while the new one was loading: back to the original, and it is not tried again
	Undo-Mod; $st.SetValue('ModFailed', 1, 'DWord'); 'mod: Explorer closed, original put back'; exit 1
}
'mod: fixed'; exit 0
