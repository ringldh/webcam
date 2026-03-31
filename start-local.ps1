$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $projectRoot ".server.pid"
$port = 8090

if (Test-Path $pidFile) {
  $oldPid = Get-Content $pidFile -ErrorAction SilentlyContinue
  if ($oldPid) {
    $p = Get-Process -Id $oldPid -ErrorAction SilentlyContinue
    if ($p) {
      Write-Host "Server already running. PID: $oldPid"
      exit 0
    }
  }
  Remove-Item $pidFile -Force -ErrorAction SilentlyContinue
}

$py = Get-Command py -ErrorAction SilentlyContinue
if (-not $py) {
  throw "Python not found. Please install Python 3 first."
}

$outLog = Join-Path $projectRoot ".server.out.log"
$errLog = Join-Path $projectRoot ".server.err.log"

$proc = Start-Process `
  -FilePath "py" `
  -ArgumentList "-3", "-m", "http.server", "$port", "--bind", "0.0.0.0" `
  -WorkingDirectory $projectRoot `
  -PassThru `
  -RedirectStandardOutput $outLog `
  -RedirectStandardError $errLog

Start-Sleep -Milliseconds 600
if ($proc.HasExited) {
  $errText = ""
  if (Test-Path $errLog) {
    $errText = Get-Content $errLog -Raw
  }
  throw "Server failed to start. $errText"
}

$proc.Id | Set-Content -Encoding ASCII $pidFile

$ips = @()
try {
  $ips = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop |
    Where-Object {
      $_.IPAddress -notlike "127.*" -and
      $_.IPAddress -notlike "169.254.*" -and
      $_.PrefixOrigin -ne "WellKnown"
    } |
    Select-Object -ExpandProperty IPAddress
} catch {
  $ips = ipconfig |
    Select-String "IPv4" |
    ForEach-Object { ($_ -split ":")[-1].Trim() } |
    Where-Object { $_ -and $_ -notlike "127.*" -and $_ -notlike "169.254.*" }
}

Write-Host "Server started. PID: $($proc.Id)"
Write-Host "Local:  http://localhost:$port"
foreach ($ip in $ips) {
  Write-Host "Mobile: http://$ip`:$port"
}
Write-Host "Tip: Phone and computer must be on the same Wi-Fi."
