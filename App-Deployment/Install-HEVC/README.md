# Deploy OEM HEVC & HEIF Media Extensions (Intune Win32 / Platform Script)

## Problem
Windows 10/11 enterprise images often lack native HEVC (H.265) and HEIF codec support, causing iPhone photos (`.heic`) and modern MP4 recordings to fail when opened by end users. Running standard `winget` commands in Microsoft Intune frequently fails because `winget.exe` is not registered in the `PATH` variable for the `NT AUTHORITY\SYSTEM` account.

## Solution
This script solves both issues by:
1. Checking for pre-cached Appx packages on disk and registering them across user profiles via `Add-AppxPackage -RegisterByFamilyName`.
2. Dynamically resolving the full path to `winget.exe` inside `C:\Program Files\WindowsApps`.
3. Silently installing the free OEM **HEVC Video Extension** (`9N4WGH0Z6VHQ`) and **HEIF Image Extension** (`9PMMSR1CGPWG`) from the `msstore` source in machine scope.

## Intune Configuration
* **Run this script using the logged-on credentials:** No (`SYSTEM` context)
* **Enforce script signature check:** No
* **Run script in 64-bit PowerShell Host:** Yes
