# Windows Hello for Business — Cloud Trust & PIN Recovery (Settings Catalog)

## Overview
This Microsoft Intune **Settings Catalog** policy enables **Windows Hello for Business (WHfB)** at the user level with self-service PIN recovery and **Cloud Trust** for seamless authentication against on-premises resources during hybrid/Entra ID migrations.

## Policy Settings

| Scope | Category | Setting Name | Configured Value | Operational Purpose |
| :--- | :--- | :--- | :--- | :--- |
| **Device** | PassportForWork | Use Cloud Trust for On-Premises Authentication | `Enabled` (`true`) | Allows WHfB sign-ins to access on-premises resources without legacy PKI/certificate infrastructure. |
| **User** | PassportForWork | Use Windows Hello for Business | `Enabled` (`true`) | Enables WHfB enrollment/sign-in for assigned users. |
| **User** | PassportForWork | Enable PIN Recovery | `Enabled` (`true`) | Allows users to recover forgotten PINs without opening a help desk ticket. |

## Rollout & Validation Strategy
* **Pilot Validation:** Started as a scoped test policy (`Test WHFB`) to validate simple sign-in and hybrid resource access before wider rollout.
* **Sanitization Note:** Exported policy IDs, timestamps, role scope tags, and Graph OData metadata were removed; `{tenantid}` resolves dynamically per Entra ID tenant.
```[cite: 5]

### 3. Main Repo Index Row (`intune-endpoint-management/README.md`)
Add this row to **Repository Index**:

```markdown
| **Settings Catalog** | [Windows Hello for Business (Cloud Trust)](./Settings-Catalog/Windows-Hello-for-Business) | Windows 10/11 (MDM) | Enables user-scoped WHfB with PIN recovery and Cloud Trust for on-premises authentication using a sanitized Graph export. |
```[cite: 5]
