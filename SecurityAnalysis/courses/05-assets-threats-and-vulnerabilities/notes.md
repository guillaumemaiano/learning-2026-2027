# Cloud Security & Governance Notes

* **Market Context:** Rapid cloud adoption is driving high demand for cloud security talent (ranked a top cybersecurity skill by Burning Glass).
* **Core Takeaway:** Maturing cloud ecosystems introduce evolving security models and risks. Understanding available cloud services is essential for protecting corporate assets.

## Key Resources
* **[U.K. NCSC](https://www.ncsc.gov.uk/collection/cloud):** Deployment guidance based on the shared responsibility model. ([Overview](https://www.ncsc.gov.uk/collection/cloud/introduction-to-cloud-security))
* **[Cloud Security Alliance®](https://cloudsecurityalliance.org/):** Best practices for secure cloud environments; paid membership includes [research](https://cloudsecurityalliance.org/research), certifications, and tools.
* **[CompTIA Cloud+](https://www.comptia.org/en-us/certifications/cloud/):** Foundational certification for cloud security specialists.

## Security Culture & Planning
* **Culture:** Requires organization-wide buy-in and clear expectations to mitigate data loss, malfunctions, and human error.
* **Policies:** High-level directives and objectives (e.g., Acceptable Use Policy).
* **Standards:** Tactical benchmarks used to implement and measure policies (e.g., NIST guidelines).
* **Procedures:** Step-by-step workflows that operationalize plans for consistency and accountability (e.g., password resets).

## Compliance & NIST CSF
* **Compliance:** Aligning with internal standards and external regulations (especially in healthcare and finance) preserves data integrity, stakeholder trust, and reduces legal/financial risk.
* **NIST CSF:** Voluntary risk-management framework built on three pillars:
  * **Core:** Identify, Protect, Detect, Respond, Recover.
  * **Tiers:** Maturity scale from Level 1 (passive) to Level 4 (adaptive).
  * **Profiles:** Snapshot of the organization's current security posture.

## NIST Cybersecurity Framework (CSF) Summary

The **NIST Cybersecurity Framework (CSF)** is a voluntary, adaptable tool designed to help organizations of any size manage cybersecurity risk and meet mandatory regulatory compliance. Originally built for critical infrastructure, it operates through three core components:

* **Core:** Six key security outcomes (*Identify, Protect, Detect, Respond, Recover,* and *Govern*).
* **Tiers:** A 1-to-4 scale measuring the maturity of an organization's security posture.
* **Profiles:** Custom templates used to baseline current security against industry standards.

To implement it, organizations assess their current security posture and business risks, identify and prioritize gaps, and execute an actionable plan to protect vital assets.

## Security Controls & Information Privacy

Security controls are safeguards designed to mitigate risk, protect organizational assets, and regulate information privacy.

* **Types of Security Controls**
  * **Technical:** Automated/technology-based safeguards (e.g., encryption, authentication).
  * **Operational:** Day-to-day human processes and execution (e.g., security training, incident response).
  * **Managerial:** Governance frameworks establishing policies, procedures, and standards for risk reduction.

* **Information Privacy & Access**
  * **Information Privacy:** The right of individuals and organizations to control how, when, and to what extent their data is shared.
  * **Principle of Least Privilege:** Access is restricted to only the specific permissions required for a user's role and task.

* **Data Roles & Responsibilities**
  * **Data Owner:** Determines permissions for accessing, editing, using, or deleting specific information assets.
  * **Data Custodian:** Person, organization, or system responsible for the secure handling, storage, and transport of data.

> The five-stage data lifecycle (collect, store, use, archive, and destroy) helps security teams establish policies and controls that keep data secure, accessible, and recoverable, while data governance ensures privacy, accuracy, and availability across systems by assigning responsibilities to data owners (access decision-makers), data custodians (safe handling and storage), and data stewards (policy maintainers). 

### Valuable data

Legally protected information—including personally identifiable information (PII) and sensitive PII (SPII), which require stricter controls like need-to-know access—is governed by regulations such as HIPAA and GDPR to safeguard protected health information (PHI) and individual privacy.

### Privacy and Security, the key difference nobody ever tells you about

Privacy is about providing people with control over their personal information and how it's shared. Security is about protecting people’s choices and keeping their information safe from potential threats.

## Privacy, Security & Compliance Overview -- 7 important ideas, the last one will shock you[^1]

* **Privacy vs. Security**
  * **Information Privacy:** Gives individuals control over how their personal data is collected, used, and shared.
  * **Information Security (InfoSec):** Protects those choices and safeguards data from unauthorized access, misuse, or threats across all states.

* **Key Regulations & Standards**
  * **GDPR:** Grants EU residents control over their personal data; applies globally to any organization processing that data.
  * **PCI DSS:** Secures payment card transactions against fraud.
  * **HIPAA:** Protects patient medical records in the U.S.

* **Audits vs. Assessments**
  * **Security Audits:** Formal evaluations—typically conducted annually by internal or third-party teams—to verify compliance with policies and regulations.
  * **Security Assessments:** Frequent internal checks (usually every 3 to 6 months) to measure system resilience against active threats.

## Authentication, Factors & Access Security

* **Purpose of Authentication:** Verifies a user's identity by matching submitted credentials against records on file; serves as the first step in the **AAA** (*Authentication, Authorization, Accounting*) framework.
* **Authentication Factors:**
  * **Knowledge:** Something the user knows (e.g., password, security question).
  * **Ownership:** Something the user has (e.g., one-time passcode).
  * **Characteristic:** Something the user is (e.g., biometric traits like fingerprint scans).
* **Balancing Security & Convenience:**
  * **SSO (Single Sign-On):** Consolidates multiple logins into one session to streamline access and reduce repeated sign-ins.
  * **MFA (Multi-Factor Authentication):** Requires two or more independent credentials to strengthen security—often paired with SSO.

## SSO, MFA & Defense-in-Depth Access

* **Single Sign-On (SSO):**
  * Consolidates multiple logins into one credential set via trusted third-party providers and encrypted tokens, using protocols such as **LDAP** (on-premises) and **SAML** (cloud).
  * Reduces password fatigue and improves user experience, but introduces a single-point-of-failure risk if the primary credential is compromised.

* **Multi-Factor Authentication (MFA):**
  * Requires two or more distinct verification factors: **something you know** (passwords), **something you have** (one-time passcodes), or **something you are** (biometrics).
  * Strengthens security—especially in cloud environments—by making unauthorized access harder to imitate or brute-force.

* **Combining SSO & MFA:**
  * Mitigates single-password risk while keeping entry points streamlined.
  * Delivers defense-in-depth security without sacrificing ease of access for authorized users.

## Authorization, Network Security & API Tokens

* **Core Authorization Principles**
  * Determines permitted actions for an authenticated entity and enforces time-bounded access.
  * **Separation of Duties:** Prevents misuse and lowers failure risk by ensuring no single user holds conflicting levels of control.

* **Network Access & Protocols**
  * **HTTP Basic Auth:** Transmits credentials openly across the network; insecure compared to **HTTPS**, which protects data in transit.
  * Authorization and least-privilege rules apply across people, networks, databases, and processes based on assigned roles.

* **OAuth & API Tokens**
  * **OAuth:** Open-standard protocol enabling delegated access between applications without exposing user passwords.
  * Uses **API tokens** (encrypted/encoded data blocks carrying identity and permission scopes) to verify authorized access
  * Preserves existing security measures like multi-factor authentication.

  ## AAA: Accounting, Sessions & Hijacking Risks

  >  Authentication, Authorization, and Accounting (AAA) 

* **Role of Accounting & Access Logs**
  * Tracks who accesses a system, when, and which resources they use.
  * Primary source for analysts to spot anomalies (e.g., failed login spikes), detect breaches, and investigate incidents.

* **Sessions & Session Tracking**
  * **Session:** Request-response sequence capturing user activity from entry to exit.
  * Managed via a unique session ID and session cookies exchanged between client and server to avoid resending credentials on every request.

* **Session Hijacking Risks**
  * Stealing a session ID enables impersonation (**session hijacking**), risking financial/data theft and lateral movement across linked **SSO** systems.
  * Reinforces the need for continuous log monitoring.

## Defense in Depth (The Castle Approach)

A layered security framework that reduces risk by deploying multiple overlapping barriers to protect critical assets if any single control fails.

* **The Castle Approach Concept**
  * Mirrors medieval castle defenses (moats, walls, watchtowers), using distinct layers to halt threats that breach an outer barrier.
  * Minimizes risk by identifying vulnerabilities at each stage and applying redundant, overlapping controls.

* **Outer & Network Layers**
  * **Perimeter Layer:** Focuses on user authentication (e.g., usernames, passwords) to filter external access and admit only trusted partners.
  * **Network Layer:** Aligns with authorization controls, deploying technologies such as network firewalls to secure traffic.

* **Devices, Interfaces & Critical Assets**
  * **Endpoint Layer:** Protects network devices with controls such as antivirus software.
  * **Application Layer:** Embeds security controls—such as multi-factor authentication (MFA)—directly within user applications.
  * **Data Layer:** Safeguards critical assets (e.g., personally identifiable information) using controls like asset classification as data moves in and out of the environment.

## Vulnerabilities, CVE & CVSS

* **Vulnerabilities vs. CVE**
  * **Vulnerability vs. Exposure:** A vulnerability is an internal system weakness; an exposure is a specific mistake/condition that threat actors can exploit.
  * **CVE List:** Created by the MITRE Corporation; a standardized, public dictionary of known security flaws.

* **CVE ID Assignment Criteria**
  * **CNA Review:** A CVE Numbering Authority (CNA) validates that reported issues are independent, recognized security risks backed by evidence.
  * **Scope Rule:** Must affect a single codebase or program source code to receive an official CVE ID.

* **Severity Scoring (CVSS)**
  * **NVD & CVSS:** Evaluated by the NIST National Vulnerability Database on a 0–10 scale.
  * **Risk Thresholds:** Below 4.0 = low risk; above 9.0 = critical risk requiring immediate remediation.

## OSINT (Open-Source Intelligence)

* **Information vs. Intelligence:** Raw facts/data become actionable intelligence only after analysis and interpretation guide defensive decisions (e.g., prioritizing patches).
* **Defensive Role:** Monitors public sources (forums, blogs, social media) to spot emerging threats, exposures, and control gaps before exploitation.
* **Core Tooling**
  * **[VirusTotal](https://www.virustotal.com):** Reputation/analysis for files, URLs, and IPs.
  * **[Have I Been Pwned](https://haveibeenpwned.com):** Breach exposure checks for accounts/credentials.
  * **[MITRE ATT&CK®](https://attack.mitre.org):** Adversary TTPs (tactics, techniques, and procedures) knowledge base.
  * **[OSINT Framework](https://osintframework.com):** Directory/aggregator of open-source collection tools.

## Vulnerability Assessments

An internal security review that identifies flaws, supports regulatory compliance, and prioritizes fixes prior to exploitation.

* **Purpose**
  * Internally evaluates and scores weaknesses to defend systems proactively and satisfy compliance mandates.
  * Directs limited security capacity toward the highest-risk assets.

* **Discovery & Analysis**
  * **Identification:** Automated scanners and manual checks establish a baseline inventory of vulnerabilities.
  * **Analysis:** Reviews findings to determine root causes and sources.

* **Prioritization & Remediation**
  * **Risk Assessment:** Scores issues by likelihood of exploitation and impact severity to rank remediation order.
  * **Remediation:** Security and IT coordinate fixes via patches, OS updates, or revised procedures.

  ----

  [^1]: oops I watched too much Youtube marketing courses
