<#
.SYNOPSIS
    Deploys the OEM HEVC Video Extension and HEIF Image Extension via SYSTEM context in Microsoft Intune.

.DESCRIPTION
    1. Attempts to re-register cached local Appx packages for all users if already present on disk.
    2. Dynamically resolves winget.exe inside C:\Program Files\WindowsApps so it executes reliably under the NT AUTHORITY\SYSTEM account.
    3. Silently installs the free OEM HEVC Video Extension (9N4WGH0Z6VHQ) and HEIF Image Extension (9PMMSR1CGPWG) from the Microsoft Store in machine scope.

.NOTES
    Deployment Context: System (64-bit)
    Platform: Windows 10 / Windows 11
#>

# 1. Re-register cached HEVC/HEIF packages for all users if already present on disk
try {
    Add-AppxPackage -RegisterByFamilyName -MainPackage "Microsoft.HEVCVideoExtension_8wekyb3d8bbwe" -ErrorAction SilentlyContinue
    Add-AppxPackage -RegisterByFamilyName -MainPackage "Microsoft.HEIFImageExtension_8wekyb3d8bbwe" -ErrorAction SilentlyContinue
} catch {}

# 2. Locate winget.exe explicitly in WindowsApps to ensure SYSTEM context execution
$WingetPath = Get-ChildItem -Path "C:\Program Files\WindowsApps" -Filter "winget.exe" -Recurse -ErrorAction SilentlyContinue |
              Select-Object -First 1 -ExpandProperty FullName

if ($WingetPath) {
    Write-Output "Found winget executable at: $WingetPath"

    # Install Free OEM HEVC Video Extension (Product ID: 9N4WGH0Z6VHQ)
    Start-Process -FilePath $WingetPath -ArgumentList "install -e --id 9N4WGH0Z6VHQ --source msstore --silent --accept-package-agreements --accept-source-agreements --scope machine" -Wait -NoNewWindow

    # Install Free HEIF Photo Extension (Product ID: 9PMMSR1CGPWG)
    Start-Process -FilePath $WingetPath -ArgumentList "install -e --id 9PMMSR1CGPWG --source msstore --silent --accept-package-agreements --accept-source-agreements --scope machine" -Wait -NoNewWindow
} else {
    Write-Error "Winget executable not found in Program Files\WindowsApps."
    exit 1
}
