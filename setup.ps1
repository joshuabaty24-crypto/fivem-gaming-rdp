#Requires -RunAsAdministrator

Write-Host "FiveM gaming PC setup" -ForegroundColor Cyan

# Check Windows edition and GPU
$os = Get-CimInstance Win32_OperatingSystem
$gpu = Get-CimInstance Win32_VideoController
$cpu = Get-CimInstance Win32_Processor
$ram = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 1)

Write-Host "Windows: $($os.Caption)" 
Write-Host "CPU: $($cpu.Name)"
Write-Host "RAM: $ram GB"
Write-Host "GPU: $($gpu.Name -join ', ')"

# Warn when no NVIDIA adapter is detected
if (-not (($gpu.Name -join ' ') -match 'NVIDIA')) {
    Write-Warning "NVIDIA GPU was not detected. Install the GPU drivers and re-run this script."
}

# Reduce unnecessary startup delays for a local game-session setup
try {
    Get-Service "SysMain" -ErrorAction SilentlyContinue | Set-Service -StartupType Disabled
} catch {}

# Verify Remote Desktop is disabled from public exposure by default
Set-ItemProperty -Path 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name 'fDenyTSConnections' -Value 1

# Create official FiveM shortcut
$desktop = [Environment]::GetFolderPath('Desktop')
$shortcutPath = Join-Path $desktop 'FiveM Official Download.url'
@"
[InternetShortcut]
URL=https://fivem.net/
"@ | Set-Content -Encoding ASCII $shortcutPath

Write-Host "Setup checks complete." -ForegroundColor Green
Write-Host "Next: install Tailscale and Parsec, then create a room using your own account."
Write-Host "Do not forward port 3389 directly to the internet."
