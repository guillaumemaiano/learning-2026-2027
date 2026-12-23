# MITRE ATT&CK v18: Data Sources Deprecation (`DS0029`)

## Key Takeaway
The deprecation warning on **DS0029 (Network Traffic)** is **not** because network telemetry is obsolete. In **ATT&CK v18 (October 2025)**, MITRE deprecated **all legacy Data Sources** as part of a framework-wide overhaul of detection modeling.

## Why It Happened
* **Schema & Model Shift:** MITRE moved away from the legacy *Data Source / Data Component* structure toward newer detection-modeling objects (introduced in ATT&CK v18 / *Detection Strategies*).
* **Taxonomy Retirement:** The warning reflects changes in the ATT&CK STIX data model and website structure—not a decline in the value of network logs.

## Practical Impact
* **Keep your telemetry:** Continue collecting and monitoring network traffic (e.g., NetFlow/IPFIX, PCAP, Zeek, firewall/Sysmon network logs).
* **Update your mappings:** Avoid pinning new course examples, SIEM rules, or coverage matrices to legacy `DSxxxx` IDs (like `DS0029`).
* **Audit tooling:** Check existing detection metadata or scripts for hardcoded `DSxxxx` references when upgrading to ATT&CK v18+ STIX bundles.

## Reference
* [MITRE ATT&CK DS0029 (Network Traffic)](https://attack.mitre.org/datasources/DS0029/)
* ATT&CK v18 Release Notes (October 2025) & ATT&CK Data Model documentation