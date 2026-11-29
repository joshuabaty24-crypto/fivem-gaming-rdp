#Requires -RunAsAdministrator
$ErrorActionPreference = 'Stop'

Write-Host 'Configuring private Remote Desktop access over Tailscale...' -ForegroundColor Cyan

$os = Get-CimInstance Win32_OperatingSystem
if ($os.Caption -match 'Home') {
    throw 'Windows Home cannot host Microsoft Remote Desktop. Use Windows Pro, Enterprise, or Education, or use Parsec instead.'
}

# Require Network Level Authentication for RDP connections.
$rdpTcpPath = 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp'
Set-ItemProperty -Path $rdpTcpPath -Name UserAuthentication -Type DWord -Value 1

# Enable Remote Desktop connections.
Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Type DWord -Value 0
Set-Service -Name TermService -StartupType Manual
Start-Service -Name TermService

# Allow built-in RDP firewall rules only from Tailscale IPv4 addresses.
$rdpRules = Get-NetFirewallRule -DisplayGroup 'Remote Desktop' -ErrorAction SilentlyContinue
if (-not $rdpRules) {
    throw 'Could not find Windows Remote Desktop firewall rules. Confirm Windows is Pro/Enterprise/Education and try again.'
}
$rdpRules | Set-NetFirewallRule -Enabled True -Profile Any
$rdpRules | Get-NetFirewallAddressFilter | Set-NetFirewallAddressFilter -RemoteAddress '100.64.0.0/10'

Write-Host ''
Write-Host 'RDP is enabled with Network Level Authentication and firewall access limited to Tailscale.' -ForegroundColor Green
Write-Host 'Confirm Tailscale is installed and signed in on this PC and your client device.'
Write-Host 'Find this PC\'s Tailscale IP in the Tailscale app, then connect to that IP using Remote Desktop.'
Write-Host 'Do not forward port 3389 on your router. The PC must be powered on and awake.'
Write-Host "Windows edition: $($os.Caption)"
