$ErrorActionPreference = "Stop"

$ruleName = "Webcam Local 8090"

$existing = Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue
if ($existing) {
  Write-Host "Firewall rule already exists: $ruleName"
  exit 0
}

New-NetFirewallRule `
  -DisplayName $ruleName `
  -Direction Inbound `
  -Action Allow `
  -Protocol TCP `
  -LocalPort 8090 `
  -Profile Private

Write-Host "Firewall inbound rule added for TCP 8090 (Private profile)."

