# EPICZONE TOOLBOX <3  v1.3 - one-line launcher:  irm https://raw.githubusercontent.com/WindowsTools2077/Epiczone_Toolbox/main/run.ps1 | iex
# Downloads the toolbox to a temp folder, runs it as admin, and deletes the download when the toolbox is closed.
$ErrorActionPreference = 'Stop'
$ver = '1.3 '
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$url = 'https://raw.githubusercontent.com/WindowsTools2077/Epiczone_Toolbox/main/EpicZoneToolbox.ps1'
$dir = Join-Path $env:TEMP ('EpicZoneToolbox_run_' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
$ps1 = Join-Path $dir 'EpicZoneToolbox.ps1'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
try {
    $wc = New-Object Net.WebClient
    $wc.Headers['User-Agent'] = 'EpicZoneToolbox-run'
    $bytes = $wc.DownloadData($url + '?t=' + [DateTime]::UtcNow.Ticks)
    if ($bytes.Length -lt 100000) { throw 'download looks incomplete' }
    [IO.File]::WriteAllBytes($ps1, $bytes)
} catch {
    Write-Host "Download failed: $($_.Exception.Message)"
    Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
    return
}
# elevated helper (hidden): runs the toolbox, waits until it (and any restart of it) is gone, then deletes the download
$helper = @"
`$ps1 = '$ps1'; `$dir = '$dir'
`$p = Start-Process -FilePath "`$env:windir\System32\WindowsPowerShell\v1.0\powershell.exe" -WindowStyle Hidden -PassThru -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File "' + `$ps1 + '"')
`$p.WaitForExit()
Start-Sleep -Seconds 4
`$t0 = Get-Date
while (`$true) {
    if (@(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue | Where-Object { `$_.CommandLine -like ('*' + `$ps1 + '*') }).Count -gt 0) { Start-Sleep -Seconds 2; continue }
    # the toolbox leaves .restart while it restarts itself (theme / performance mode): wait for the new copy
    if ((Test-Path -LiteralPath (Join-Path `$dir '.restart')) -and (((Get-Date) - `$t0).TotalSeconds -lt 60)) { Start-Sleep -Seconds 2; continue }
    break
}
Remove-Item -LiteralPath `$dir -Recurse -Force -ErrorAction SilentlyContinue
"@
$enc = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($helper))
try {
    Start-Process -FilePath "$env:windir\System32\WindowsPowerShell\v1.0\powershell.exe" -Verb RunAs -WindowStyle Hidden -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -EncodedCommand ' + $enc)
    Write-Host "EpicZone Toolbox v$ver is starting..."
} catch {
    Write-Host 'Admin permission was refused, nothing was started.'
    Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
}
