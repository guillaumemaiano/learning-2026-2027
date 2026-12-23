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

## Attacker Mindset & Threat Simulations

* **Attacker Mindset:** Treating security weaknesses like a controlled experiment—deliberately thinking like an adversary to test assumptions and refine security plans.
* **Proactive vs. Reactive Framing:**
  * **Proactive (Red Team):** Spends more time *planning* than executing; uses tactics like fictitious emails (phishing) to test staff awareness.
  * **Reactive (Blue Team):** Focuses on asset discovery and relies on vulnerability scanning tools to guide remediation.
* **Vulnerability Scanner Definition:** Software that automatically compares known CVEs against technologies on a network.
* **Reporting Findings:** Documenting exercise results clearly for supervisors or service providers is highlighted as a core analyst skill.
* **Reference Link:** [NIST National Vulnerability Database (NVD)](https://nvd.nist.gov/) for tracking current CVEs.

## Threat Actors, Hackers, APTs & Attack Vectors

* **Threat Actor Categories (by Motivation)**
  * Any person or group (internal/external, intentional/accidental) posing a security risk.
  * **Competitors:** Rival firms benefiting from leaked information.
  * **State Actors:** Government intelligence agencies.
  * **Criminal Syndicates:** Organized, profit-driven groups.
  * **Insider Threats:** Current/former authorized users compromising assets (accidentally or maliciously).
  * **Shadow IT:** Users operating unapproved technologies outside IT governance (e.g., personal email for work).

* **Hacker Types (by Intent)**
  * **Unauthorized (Malicious):** Commit crimes; includes low-skill **script kiddies** who rely on pre-written code.
  * **Authorized (Ethical):** Improve security; includes internal teams, external vendors, and **bug bounty** freelancers.
  * **Semi-Authorized:** May bend ethical/legal rules without purely malicious intent (e.g., **hacktivists** exploiting flaws for political goals or public awareness).

* **Advanced Persistent Threats (APTs)**
  * Long-term, stealthy unauthorized access—typically tied to nation-states/state-sponsored actors.
  * Focused on surveillance and intelligence gathering targeting government, defense, finance, and telecom.
  * Often compromise smaller private businesses first as stepping stones toward larger targets.

* **Common Attack Vectors (Access Points)**
  * **Physical:** Direct access to hardware; removable media (e.g., USB drives).
  * **Digital / Comms:** Email (personal or work), social media platforms.
  * **Network / Infrastructure:** On-premises wireless networks, third-party cloud services.
  * **Third-Party:** Supply chains (vendors acting as backdoors).
  * *Operational tie-in:* Actor profile shapes likely vectors (e.g., remote workers pose higher email risk than direct physical risk).

  ## Brute Force Attacks & Defenses

* **Attack Types**
  * **Simple brute force:** Trial-and-error credential guessing.
  * **Dictionary:** Tests wordlists/common credentials.
  * **Reverse brute force:** One credential tested across multiple systems/accounts.
  * **Credential stuffing:** Reuses leaked breach pairs elsewhere (**pass-the-hash** reuses stolen unsalted hashes to open sessions).
  * **Exhaustive key search:** Brute-forcing encryption keys.

* **Tools**
  * **Aircrack-ng** (Wi-Fi), **Hashcat**, **John the Ripper**, **Ophcrack**, **THC Hydra**.

* **Defenses**
  * **MFA:** Blocks single-factor compromise.
  * **CAPTCHA:** Challenge-response bot filter.
  * **Hashing + salting:** Breaks rainbow/dictionary lookups.
  * **Password policies & lockouts:** Length/complexity, rate-limiting/lockouts; reference **NIST SP 800-63B-4**.

## Social Engineering

* **Core Concept**
  * Manipulates human behavior rather than technical flaws to bypass security protocols.
  * Occurs online, in person, or over extended periods (from quick impersonation scams to long-term social media monitoring).

* **Attack Stages**
  1. **Reconnaissance:** Gather intelligence on the target.
  2. **Pretexting:** Establish trust using disguised identities/scenarios.
  3. **Exploitation:** Apply persuasion tactics to extract information or access.
  4. **Exit:** Disconnect cleanly to conceal tracks.

* **Defenses**
  * **Managerial & Technical Controls:** Enforce clear policies and patch management standards (e.g., **NIST SP 800-40**).
  * **Security Awareness:** Train staff to recognize common manipulation patterns that exploit curiosity or helpfulness.

## Social Engineering Tactics & Defenses

* **Core Concept:** Exploits human psychology (curiosity, generosity, excitement) rather than technical flaws to bypass security controls—making anyone from entry-level staff to executives vulnerable.
  * *Notable example:* **2020 Twitter Hack** — attackers used phone spear phishing (*vishing*) posing as IT to compromise internal admin tools and hijack 130+ high-profile accounts.

* **Common Attack Types**
  * **Baiting:** Tempts targets into compromising security (e.g., leaving an infected USB drive to be plugged in).
  * **Phishing:** Digital messages (typically email) tricking targets into revealing sensitive data or installing malware.
  * **Quid pro quo:** Variant of baiting promising a reward/benefit in exchange for access, info, or money (e.g., fake bank rep offering a lower credit card rate for account details).
  * **Tailgating (Piggybacking):** Unauthorized person follows an authorized person into a restricted physical area.
  * **Watering hole:** Compromising a legitimate website frequented by a target group to deliver malware (e.g., the **Holy Water** campaign disclosed in 2020, which infected religious, charity, and volunteer sites with malicious scripts posing as Adobe Flash updates).

* **Awareness & Training Focus**
  * **Scrutinize communications:** Check sender names, email addresses, and spelling errors on unexpected messages.
  * **Limit public oversharing:** Avoid posting exploitable details on social media.
  * **Skepticism over curiosity:** Don't click attachments, links, or ads that seem too good to be true.
  * Extend awareness beyond employees to **customers**; analysts reinforce this by testing systems and documenting safe practices.

* **Layered Technical Defenses**
  * Firewalls, **MFA**, block lists, and email filtering reduce blast radius when a user makes a mistake.

  ## Phishing: Evolution & Types

* **Evolution**
  * **1990s — Mass phishing:** Broad campaigns relying on volume (e.g., **AOL Instant Messenger / AIM** fake emails using official branding to steal billing/login info for anonymous fraudulent accounts).
  * **Early 2000s — E-commerce & malware:** Shift toward spoofed sites (e.g., **eBay**, **PayPal** in late 2003) and delivering malware via email.
  * **2010s+ — Targeted phishing:** Customized attacks built around familiarity (e.g., **angler phishing**—fake customer-support accounts intercepting public complaints on social media).

* **Core Phishing Types**
  * **Email phishing:** Most common; spoofed sender pretending to be a trusted entity.
  * **Smishing:** Text-based (SMS, iMessage, WhatsApp, chat apps).
  * **Vishing:** Voice calls or voicemails.
  * **Spear phishing:** Targeted email attack aimed at specific roles/individuals (e.g., small business accountants).
  * **Whaling:** Spear phishing targeting high-ranking executives.
  * **Angler phishing:** Impersonating customer service on social media to exploit complaining users.

* **Defense & Reference**
  * No single technical fix stops phishing; combine technical filters with user awareness and training.

  * **Resources:** [Google Phishing Quiz](https://phishingquiz.withgoogle.com/) | [KnowBe4](https://www.knowbe4.com/) (trend reports/resources) | [Anti-Phishing Working Group (APWG)](https://apwg.org/) (quarterly trend reports).

  Also: [Phishing: Test Your Knowledge](https://www.youtube.com/watch?v=cKxugoXdapU) for a walkthrough of Google's official phishing quiz and how to spot malicious emails.

  ----

  [^1]: oops I watched too much Youtube marketing courses
