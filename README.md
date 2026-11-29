# fivem-gaming-rdp

A Windows 11 setup kit for securely exposing a local gaming PC to your own devices with **Tailscale + Parsec**.

This repository does not provide, host, or connect to a remote PC. It only prepares a Windows PC you own and control. Do not expose RDP's TCP 3389 directly to the internet.

## Requirements

- Windows 11
- NVIDIA GTX/RTX GPU
- Administrator access
- Internet access
- Official FiveM download

## Quick setup

1. Install current NVIDIA Game Ready or Studio drivers.
2. Install [Tailscale](https://tailscale.com/download) and sign in on the gaming PC and client devices.
3. Install [Parsec](https://parsec.app/download) on both machines and configure it for the gaming PC.
4. Run `setup.ps1` from an elevated PowerShell prompt:

```powershell
Set-ExecutionPolicy -Scope Process -Bypass
.\setup.ps1
```

## What the script does

- Applies a basic Windows gaming and remote-session configuration
- Enables PowerShell remoting only for a loopback or private-network workflow
- Creates a desktop shortcut to the official FiveM download page
- Prints GPU, Windows, RAM, network, and RDP status

It does **not** modify or bypass FiveM, anti-cheat, Windows licensing, or network restrictions.

## Security

- Use Tailscale for remote access instead of forwarding port 3389.
- Keep Windows and NVIDIA drivers updated.
- Use a strong Windows account password and Microsoft account MFA.
- Never share your Tailscale keys or account credentials.

## FiveM

Download FiveM only from the official site: https://fivem.net/

## License

MIT
