# FiveM gaming PC: private RDP setup

This repository configures a Windows PC you own for Remote Desktop access over Tailscale. It does not provide a hosted PC, cloud GPU, or FiveM installation.

## Requirements

- Windows 11 **Pro, Enterprise, or Education** (Windows Home cannot host Microsoft's built-in Remote Desktop)
- Administrator access
- Tailscale installed and signed in on both the PC and the device you'll connect from
- An account with a password; keep Network Level Authentication enabled

## Setup

1. Install Tailscale from https://tailscale.com/download on the Windows PC and your client device. Sign in to the same tailnet.
2. Download `setup.ps1` from this repository onto the Windows PC.
3. Open PowerShell **as Administrator** and run:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\setup.ps1
   ```

4. On the client, open the Remote Desktop app and connect to the Windows PC's Tailscale IP address (shown in the Tailscale app, usually in the `100.x.x.x` range). Sign in with a Windows account on that PC.
5. The PC must be powered on and awake to accept connections.

## Security notes

- The setup enables RDP inbound only from Tailscale's `100.64.0.0/10` address range and requires Network Level Authentication.
- Do **not** forward TCP/UDP port 3389 on your router or expose RDP to the public internet.
- Keep Windows and GPU drivers updated. Use a strong Windows account password and secure your Tailscale account with MFA.
- RDP is convenient for administration but may not provide good gaming performance. For interactive gaming, consider Parsec over Tailscale.
- Only install FiveM from https://fivem.net/ and follow its terms.

## Limitations

The script cannot run through GitHub or start a PC remotely. It must be run locally on the Windows host. It does not bypass Windows licensing, FiveM protections, cloud billing, or provider requirements.

## License

MIT
