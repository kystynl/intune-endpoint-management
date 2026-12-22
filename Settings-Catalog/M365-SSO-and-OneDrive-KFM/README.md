# M365 Apps Federated Activation & OneDrive Known Folder Move (Settings Catalog)

## Overview
This Microsoft Intune **Settings Catalog** policy eliminates post-enrollment user prompts by silently activating Microsoft 365 Apps using federated Entra ID credentials, signing the user into OneDrive automatically, and redirecting Windows Known Folders (`Desktop`, `Documents`, and `Pictures`) to OneDrive for Business.

## Policy Settings

| Category | Setting Name | Configured Value | Operational Purpose |
| :--- | :--- | :--- | :--- |
| **Microsoft Office 2016 (Machine)** | Automatically activate Office with federated organization credentials | `Enabled` | Silently licenses M365 desktop apps upon first launch without requiring manual user sign-in prompts. |
| **OneDrive** | Silently sign in users to the OneDrive sync app with their Windows credentials | `Enabled` | Authenticates the OneDrive sync client automatically using the primary Entra ID / hybrid Windows session token. |
| **OneDrive** | Silently move Windows known folders to OneDrive | `Enabled` (`<YOUR-ENTRA-TENANT-ID>`) | Redirects `Desktop`, `Documents`, and `Pictures` into OneDrive without end-user wizard interaction. |
| **OneDrive** | Prevent users from redirecting their Windows known folders to their PC | `Enabled` | Enforces continuous cloud backup compliance and prevents local-only data drift prior to device replacement or offboarding. |

## Rollout & Validation Strategy
* **Pilot Group Validation:** Deployed first to a scoped pilot security group (`10/10` devices succeeded with `0` errors or policy conflicts) before broad production ring assignment.
* **Sanitization Note:** Replace `<YOUR-ENTRA-TENANT-ID>` in `policy-reference.json` with your target Microsoft Entra ID Tenant GUID before importing via Microsoft Graph.
