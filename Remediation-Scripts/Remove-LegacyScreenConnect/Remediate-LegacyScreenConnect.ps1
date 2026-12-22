<#
.SYNOPSIS
    Force-removes orphaned ScreenConnect (ConnectWise Control) clients, services, registry entries, and program directories.

.DESCRIPTION
    Designed for reprovisioned or Autopilot-reset endpoints where broken MSI records or locked services prevent clean agent installation.
    Replaces deprecated WMIC uninstall calls with a native PowerShell registry sweep across 64-bit, WOW6432Node, and Installer product keys.

.NOTES
    Deployment Context: System (64-bit)
    Platform: Windows 10 / Windows 11
#>

# 1. Force stop locked ScreenConnect processes and delete Windows services
Get-Process -Name "*ScreenConnect*" -ErrorAction SilentlyContinue | Stop-Process -Force
Get-Service -Name "ScreenConnect Client*" -ErrorAction SilentlyContinue | Stop-Service -Force
Get-Service -Name "ScreenConnect Client*" -ErrorAction SilentlyContinue | ForEach-Object { sc.exe delete $_.Name }

# 2. Pure Registry Wipe (Replaces deprecated WMIC uninstall calls)
$RegPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall"
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall"
    "HKLM:\SOFTWARE\Classes\Installer\Products"
)

foreach ($Path in $RegPaths) {
    if (Test-Path $Path) {
        Get-ChildItem -Path $Path -ErrorAction SilentlyContinue | ForEach-Object {
            $KeyProperty = Get-ItemProperty -Path $_.PSPath -ErrorAction SilentlyContinue
            if ($KeyProperty.DisplayName -like "*ScreenConnect*" -or $KeyProperty.ProductName -like "*ScreenConnect*") {
                Remove-Item -Path $_.PSPath -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

# 3. Remove leftover installation directories
Remove-Item -Path "$env:ProgramFiles\ScreenConnect Client*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -Path "${env:ProgramFiles(x86)}\ScreenConnect Client*" -Recurse -Force -ErrorAction SilentlyContinue

# 4. Return clean exit code for Intune Proactive Remediations
exit 0
