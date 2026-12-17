# Rebirth 7 - builds "Weather (Rebirth)", "Currency (Rebirth)" and "Feed Headlines (Rebirth)" from the Windows 7
# gadgets already on this PC. Only Rebirth's own files are downloaded; Microsoft's files are copied locally and patched.
#   make-gadgets.ps1 -Js <folder with openmeteo.js, rebirthrates.js, rebirthfeeds.js> [-Out <gadgets folder>]
param([Parameter(Mandatory)] [string]$Js, [string]$Out)
$ErrorActionPreference = 'Stop'
$pf = if ($env:ProgramW6432) { $env:ProgramW6432 } else { $env:ProgramFiles }   # the real Program Files, also from 32-bit callers
$src = "$pf\Windows Sidebar\Gadgets"
if (-not $Out) { $Out = $src }
$u16 = [Text.Encoding]::Unicode

function Get-Enc($p) { $b = [IO.File]::ReadAllBytes($p); if ($b[0] -eq 0xFF -and $b[1] -eq 0xFE) { $u16 } elseif ($b[0] -eq 0xEF) { New-Object Text.UTF8Encoding $true } else { [Text.Encoding]::Default } }
# edit a text file keeping its own encoding; every pattern must match or the build stops
function Edit-File($p, [scriptblock]$fix) { $e = Get-Enc $p; $t = [IO.File]::ReadAllText($p, $e); $n = & $fix $t; if ($n -eq $t) { throw "nothing changed in $p" }; [IO.File]::WriteAllText($p, $n, $e) }
function Must($t, $pattern, $with) { if (-not [regex]::IsMatch($t, $pattern)) { throw "pattern not found: $pattern" }; [regex]::Replace($t, $pattern, $with) }
function New-Copy($from, $to) { $d = Join-Path $Out $to; if (Test-Path $d) { Remove-Item $d -Recurse -Force }; Copy-Item (Join-Path $src $from) $d -Recurse; Join-Path $d 'en-US' }
function Rename-Gadget($dir) { Edit-File "$dir\gadget.xml" { param($t) (Must $t '<name>([^<]*)</name>' '<name>$1 (Rebirth)</name>').Replace('microsoft.windows</namespace>', 'rebirth7</namespace>') } }
$ax = 'new ActiveXObject\("wlsrvc\.WLServices"\)'

# ---- Weather: Open-Meteo instead of MSN ----
$w = New-Copy 'Weather.Gadget' 'RebirthWeather.Gadget'
Copy-Item "$Js\openmeteo.js" "$w\js\openmeteo.js"
Edit-File "$w\js\weather.js" { param($t) $t = Must $t $ax 'new RebirthWLServices()'
	$t = Must $t 'if \( self\.factory == null \)' 'if ( true || self.factory == null )'                     # no Win7 location sensor here
	Must $t "(else\r?\n\s*\{\r?\n\s*gDefaultDisplayDegreesIn = )'Fahrenheit'" "`$1'Celsius'" }
Edit-File "$w\js\settings.js" { param($t) Must $t $ax 'new RebirthWLServices()' }
Edit-File "$w\js\localizedStrings.js" { param($t) Must $t "(\['DefaultUnit'\] = )'Fahrenheit'" "`$1'Celsius'" }
foreach ($h in 'weather.html', 'settings.html') { Edit-File "$w\$h" { param($t) Must $t '(<script src="js/localizedStrings\.js")' "<script src=`"js/openmeteo.js`" type=`"text/javascript`" language=`"javascript`"></script>`r`n`$1" } }
Edit-File "$w\gadget.xml" { param($t) $t.Replace('See what the weather looks like around the world.', 'See what the weather looks like around the world. Rebirth 7 brings it back with Open-Meteo data.') }
Rename-Gadget $w

# ---- Currency: open.er-api.com instead of MSN Money ----
$c = New-Copy 'Currency.Gadget' 'RebirthCurrency.Gadget'
Copy-Item "$Js\rebirthrates.js" "$c\js\rebirthrates.js"
Edit-File "$c\js\service.js" { param($t) Must $t $ax 'new RebirthWLServices()' }
Edit-File "$c\currency.html" { param($t) Must $t '(<script language="javascript" src="js/service\.js")' "<script language=`"javascript`" src=`"js/rebirthrates.js`" type=`"text/javascript`"></script>`r`n`$1" }
$names = [ordered]@{ HNL = 'Honduran Lempira'; NIO = 'Nicaraguan Córdoba'; CRC = 'Costa Rican Colón'; PAB = 'Panamanian Balboa'; DOP = 'Dominican Peso'; UYU = 'Uruguayan Peso'; PYG = 'Paraguayan Guaraní'; VES = 'Venezuelan Bolívar'; CUP = 'Cuban Peso'; JMD = 'Jamaican Dollar'; UAH = 'Ukrainian Hryvnia'; PLN = 'Polish Zloty'; RON = 'Romanian Leu'; PHP = 'Philippine Peso'; EGP = 'Egyptian Pound'; NGN = 'Nigerian Naira'; GHS = 'Ghanaian Cedi'; ZWL = 'Zimbabwean Dollar'; BGN = 'Bulgarian Lev'; ISK = 'Icelandic Króna' }
Edit-File "$c\js\localizedStrings.js" { param($t) foreach ($k in $names.Keys) { if ($t -notmatch "\['$k'\]") { $t += "`r`nL_localizedStrings_Text['$k'] = '$($names[$k])';" } }; $t }
Rename-Gadget $c

# ---- Feed Headlines: add, pick and remove feeds in its settings ----
$f = New-Copy 'RSSFeeds.Gadget' 'RebirthFeeds.Gadget'
Copy-Item "$Js\rebirthfeeds.js" "$f\js\rebirthfeeds.js"
$tag = '<script language="JavaScript" src="js/rebirthfeeds.js"></script>'
Edit-File "$f\RSSFeeds.html" { param($t) Must $t '(<script[^>]*src="js/RSSFeeds\.js"[^>]*></script>)' "$tag`r`n    `$1" }
$rows = @'
  <tr><td><img src="spacer.png" width="1" height="10" /></td></tr>
  <tr><td><b>Add a feed</b></td></tr>
  <tr><td nowrap="nowrap"><select id="rebirthPick" class="textbox" style="width:200px"><option value="">Choose one...</option></select> <button onclick="rebirthAddPicked()" style="width:64px">Add</button></td></tr>
  <tr><td><img src="spacer.png" width="1" height="4" /></td></tr>
  <tr><td nowrap="nowrap"><input id="rebirthUrl" class="textbox" style="width:200px" value="https://" onfocus="if(this.value=='https://')this.select()" /> <button onclick="rebirthAddUrl()" style="width:64px">Add</button></td></tr>
  <tr><td><img src="spacer.png" width="1" height="6" /></td></tr>
  <tr><td><button onclick="rebirthRemove()" style="width:180px">Remove the selected feed</button></td></tr>
  <tr><td id="rebirthMsg" style="color:#2a5d9f;padding-top:4px;height:18px"></td></tr>
'@
Edit-File "$f\settings.html" { param($t) $t = Must $t '(<script language="JavaScript" src="js/RSSFeeds\.js"></script>)' "$tag`r`n    `$1"
	Must $t '(?s)\s*<tr>\s*<td style="padding-top:7px"><a href="[^"]*" id="feedHelp"></a></td>\s*</tr>' ("`r`n" + $rows.Replace('$', '$$').TrimEnd()) }
Edit-File "$f\js\settings.js" { param($t) $t = Must $t '\t\tfeedHelp\.innerHTML = L_LINKTEXT_TEXT;' "`t`tfor (var i = 0; i < REBIRTH_FEEDS.length; i++) { var o = document.createElement(`"option`"); o.value = i; o.text = REBIRTH_FEEDS[i][0]; rebirthPick.add(o); }"
	$t + [IO.File]::ReadAllText("$Js\rebirthfeeds-settings.js") }
Rename-Gadget $f
Write-Host 'Rebirth gadgets ready'
