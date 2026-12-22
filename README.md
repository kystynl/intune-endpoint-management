# Microsoft Intune & Endpoint Management Automation

Production-tested PowerShell deployment scripts, Win32 app wrappers, and Proactive Remediations built for enterprise **Microsoft Intune**, **Entra ID**, and **Windows Autopilot** environments.

## Repository Index

| Category | Solution | Context | Description |
| :--- | :--- | :--- | :--- |
| **App Deployment** | [Deploy OEM HEVC & HEIF Extensions](./App-Deployment/Install-HEVC) | `SYSTEM` (64-bit) | Dynamically resolves `winget.exe` inside `WindowsApps` under `SYSTEM` context to install OEM HEVC (`9N4WGH0Z6VHQ`) and HEIF (`9PMMSR1CGPWG`) codecs machine-wide. |
| **Proactive Remediation** | [Force Clean Legacy ScreenConnect](./Remediation-Scripts/Remove-LegacyScreenConnect) | `SYSTEM` (64-bit) | Purges orphaned ScreenConnect services, locked processes, program directories, and 64-bit/32-bit/Installer registry keys on reprovisioned devices without `WMIC`. |

## Deployment Standards
* **Execution Context:** Designed for non-interactive `NT AUTHORITY\SYSTEM` execution in 64-bit PowerShell host environments.
* **Zero Legacy Dependencies:** Replaces deprecated `WMIC` calls and user-scoped `PATH` assumptions with native PowerShell cmdlets and explicit binary resolution.
* **Sanitization:** All scripts in this repository are scrubbed of tenant-specific identifiers, internal server URLs, and organizational metadata.
