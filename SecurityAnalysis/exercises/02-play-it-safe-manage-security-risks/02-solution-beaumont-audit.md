# Security Audit Solution: Beaumont Corporation Liners Ltd.

<details>
<summary>Click to reveal the completed Controls and Compliance Checklist</summary>

## Controls Assessment Checklist

Type an `X` in the **Yes** or **No** column to answer the question: *Does Beaumont Corporation Liners Ltd. currently have this control in place?*

| Yes | No | Control | Explanation |
| :-: | :-: | :--- | :--- |
| | X | Least Privilege | Currently, all employees have access to internally stored passenger and client data; privileges must be limited to reduce the risk of a breach. |
| | X | Disaster recovery plans | There are no disaster recovery plans in place. These must be implemented to ensure business continuity. |
| | X | Password policies | Employee password requirements are nominal and do not meet current complexity standards, which could allow a threat actor to more easily access secure data or assets via employee equipment or the internal network. |
| | X | Separation of duties | Needs to be implemented to reduce the risk of fraud and unauthorized access to critical data, since the Managing Director currently oversees day-to-day operations and directly manages payroll. |
| X | | Firewall | The existing firewall filters traffic based on an appropriately defined set of security rules. |
| | X | Intrusion detection system (IDS) | The IT department has not installed an IDS to help identify potential intrusions by threat actors. |
| | X | Backups | The company does not maintain backups of critical data, which are required to ensure business continuity in the event of a breach or outage. |
| X | | Antivirus software | Antivirus software is installed and monitored regularly by the IT department. |
| | X | Manual monitoring, maintenance, and intervention for legacy systems | The asset list includes end-of-life scheduling and manifest systems. While they are monitored and maintained, there is no regular schedule in place and intervention procedures are unclear, placing them at risk of a breach. |
| | X | Encryption | Encryption is not currently used; implementing it would protect the confidentiality of sensitive information. |
| | X | Password management system | There is no centralized password management system in place; implementing one would enforce password policies and improve IT, employee, and vendor productivity during password resets. |
| X | | Locks (offices, booking terminal, supply warehouse) | The company's physical headquarters—including the main offices, passenger booking terminal, and supply warehouse—has sufficient locks. |
| X | | Closed-circuit television (CCTV) surveillance | Up-to-date CCTV surveillance is installed and functioning at the company's physical headquarters. |
| X | | Fire detection/prevention (fire alarm, sprinkler system, etc.) | Beaumont Corporation Liners Ltd.'s physical headquarters has functioning fire detection and prevention systems. |

---

## Compliance Checklist

Type an `X` in the **Yes** or **No** column to answer the question: *Does Beaumont Corporation Liners Ltd. currently adhere to this compliance best practice?*

### Payment Card Industry Data Security Standard (PCI DSS)

| Yes | No | Best Practice | Explanation |
| :-: | :-: | :--- | :--- |
| | X | Only authorized users have access to customers' credit card information. | Currently, all employees have access to the company's internally stored data. |
| | X | Credit card information is accepted, processed, transmitted, and stored internally, in a secure environment. | Credit card information is not encrypted in the internal booking database, and all employees currently have access to internal data, including cardholder information. |
| | X | Implement data encryption procedures to better secure credit card transaction touchpoints and data. | The company does not currently use encryption to ensure the confidentiality of customers' financial information. |
| | X | Adopt secure password management policies. | Password policies are nominal, and no centralized password management system is currently in place. |

### General Data Protection Regulation (GDPR)

| Yes | No | Best Practice | Explanation |
| :-: | :-: | :--- | :--- |
| | X | E.U. customers' data is kept private/secured. | The company does not currently use encryption to ensure the confidentiality of passengers' and clients' financial and personal information. |
| X | | There is a plan in place to notify E.U. customers within 72 hours if their data is compromised/there is a breach. | The IT department has established a plan to notify E.U. passengers and clients within 72 hours of a security breach. |
| | X | Ensure data is properly classified and inventoried. | Current assets have been inventoried/listed, but not classified. |
| X | | Enforce privacy policies, procedures, and processes to properly document and maintain data. | Privacy policies, procedures, and processes have been developed and enforced among IT staff and other employees to properly document and maintain data. |

### System and Organization Controls (SOC Type 1, SOC Type 2)

| Yes | No | Best Practice | Explanation |
| :-: | :-: | :--- | :--- |
| | X | User access policies are established. | Least Privilege and Separation of Duties are not currently in place; all employees have access to internally stored data. |
| | X | Sensitive data (PII/SPII) is confidential/private. | Encryption is not currently used to ensure the confidentiality of PII/SPII. |
| X | | Data integrity ensures the data is consistent, complete, accurate, and has been validated. | The IT department has integrated controls to ensure data integrity. |
| | X | Data is available to individuals authorized to access it. | While general data availability is maintained, authorization is not restricted to only the individuals who need access to perform their jobs. |

---

## Recommendations

- **Controls:** Implement Least Privilege, separation of duties, disaster recovery plans, regular critical data backups, stronger password policies, a centralized password management system, an IDS, encryption, and a formal schedule and intervention procedure for legacy scheduling and manifest systems.
- **Compliance:** Enforce Least Privilege, separation of duties, and encryption to close PCI DSS, GDPR, and SOC gaps. Properly classify all inventoried assets to determine business continuity impact and identify any additional controls needed to protect sensitive passenger, client, and operational data.

</details>