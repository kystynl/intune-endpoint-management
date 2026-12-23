# Microsoft Intune & Endpoint Management Automation

Production-tested PowerShell deployment scripts, Win32 app wrappers, Proactive Remediations, and Settings Catalog baselines built for enterprise **Microsoft Intune**, **Entra ID**, and **Windows Autopilot** environments.

## Repository Index

| Category | Solution | Context / Target | Description |
| :--- | :--- | :--- | :--- |
| **App Deployment** | [Deploy OEM HEVC & HEIF Extensions](./App-Deployment/Install-HEVC) | `SYSTEM` (64-bit) | Dynamically resolves `winget.exe` inside `WindowsApps` under `SYSTEM` context to install OEM HEVC (`9N4WGH0Z6VHQ`) and HEIF (`9PMMSR1CGPWG`) codecs machine-wide. |
| **Proactive Remediation** | [Force Clean Legacy ScreenConnect](./Remediation-Scripts/Remove-LegacyScreenConnect) | `SYSTEM` (64-bit) | Purges orphaned ScreenConnect services, locked processes, program directories, and 64-bit/32-bit/Installer registry keys on reprovisioned devices without `WMIC`. |
| **Settings Catalog** | [M365 Apps SSO & OneDrive Known Folder Move](./Settings-Catalog/M365-SSO-and-OneDrive-KFM) | Windows 10/11 (MDM) | Configures silent federated M365 Apps activation, automatic OneDrive sign-in, and locked Known Folder Move (`Desktop`, `Documents`, `Pictures`) with sanitized Graph JSON reference. |
| **Settings Catalog** | [Windows Hello for Business (Cloud Trust & PIN Recovery)](./Settings-Catalog/Windows-Hello-for-Business) | Windows 10/11 (MDM) | Configures Cloud Trust for on-premises auth alongside user-scoped WHfB enablement and PIN recovery from a sanitized Graph JSON export. |
| **Settings Catalog** | [DNS Suffix Search List (ADMX DNS Client)](./Settings-Catalog/DNS-Suffix-Search-List) | Windows 10/11 (MDM) | Configures a sanitized ADMX DNS suffix search list assigned at the device level via a security group to mitigate post-migration ERP slowdowns. |

## Deployment Standards
- **Execution Context:** Scripts are engineered for non-interactive `NT AUTHORITY\SYSTEM` execution in 64-bit PowerShell host environments.
- **Zero Legacy Dependencies:** Replaces deprecated `WMIC` calls and user-scoped `PATH` assumptions with native PowerShell cmdlets and explicit binary resolution.
- **Policy-as-Code & Sanitization:** Configuration baselines and scripts are scrubbed of tenant GUIDs, internal server URLs, and organizational metadata before publication.
