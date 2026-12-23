# DNS Suffix Search List (Settings Catalog)

## Overview
This Microsoft Intune **Settings Catalog** policy configures the ADMX DNS Client **DNS Suffix Search List** on Windows 10/11 endpoints. It was created to address post-migration slowness in line-of-business ERP traffic on Autopilot and Entra-joined machines that still depend on internal DNS suffix resolution.

## Policy Settings

| Category | Setting Name | Configured Value | Operational Purpose |
| :--- | :--- | :--- | :--- |
| **DNS Client (ADMX)** | DNS Suffix Search List | `<INTERNAL-DNS-SUFFIX>` | Appends the internal search suffix so unqualified or hybrid hostnames resolve cleanly without relying on slow fallback behavior. |

## Assignment & Rollout Notes
* **Device-Scoped Security Group:** Scoped to a dedicated Entra ID security group and assigned at the **device level** so name-resolution behavior is consistent before sign-in and across multi-user workstations.
* **Pilot Validation:** Started as a scoped test policy targeting affected ERP endpoints before broader rollout.
* **Sanitization:** Exported policy IDs, timestamps, role scope tags, and Graph OData metadata were removed; the internal domain suffix was replaced with `<INTERNAL-DNS-SUFFIX>`.
