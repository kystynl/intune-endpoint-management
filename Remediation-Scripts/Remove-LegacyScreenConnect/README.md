# Force Clean Legacy ScreenConnect Instances (Intune Proactive Remediation)

## Problem
When reprovisioning endpoints or running Windows Autopilot resets, leftover **ScreenConnect (ConnectWise Control)** services, corrupted MSI product keys, or locked folders often block fresh agent deployments. Traditional `wmic product where ... call uninstall` commands are deprecated in modern Windows 11 builds and fail when MSI metadata is damaged.

## Solution
This Proactive Remediation package performs a thorough, dependency-free cleanup:
1. Terminates active `*ScreenConnect*` processes and deletes any registered `ScreenConnect Client*` Windows services via `sc.exe`.
2. Sweeps 64-bit Uninstall, 32-bit `WOW6432Node` Uninstall, and `HKLM:\SOFTWARE\Classes\Installer\Products` registry hives to remove orphaned MSI/installer entries without relying on `WMIC`.
3. Deletes leftover directories in `Program Files` and `Program Files (x86)`.

## Intune Proactive Remediation Settings
* **Detection script:** `Detect-LegacyScreenConnect.ps1`
* **Remediation script:** `Remediate-LegacyScreenConnect.ps1`
* **Run this script using the logged-on credentials:** No (`SYSTEM`)
* **Run script in 64-bit PowerShell Host:** Yes
