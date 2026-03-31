$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $projectRoot ".server.pid"

if (-not (Test-Path $pidFile)) {
  Write-Host "No pid file found. Server may already be stopped."
  exit 0
}

$pid = Get-Content $pidFile -ErrorAction SilentlyContinue
if ($pid) {
  $proc = Get-Process -Id $pid -ErrorAction SilentlyContinue
  if ($proc) {
    Stop-Process -Id $pid -Force
    Write-Host "Server stopped. PID: $pid"
  } else {
    Write-Host "Process not running. PID in file: $pid"
  }
}

Remove-Item $pidFile -Force -ErrorAction SilentlyContinue

