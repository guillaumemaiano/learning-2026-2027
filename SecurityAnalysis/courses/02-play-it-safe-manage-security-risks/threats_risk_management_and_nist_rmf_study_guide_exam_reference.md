# Threats, Risk Management, and NIST RMF: Study Guide & Exam Reference

## 1. Core Risk Fundamentals: Threats, Risks, and Vulnerabilities

Understanding how threats, vulnerabilities, and asset value interact is foundational to assessing organizational risk and maintaining a strong **security posture**.

### The Risk Relationship

$$
\text{Risk} = \text{Threat} \times \text{Vulnerability} \times \text{Asset Impact}
$$

* **Threat:** Any circumstance, actor, or event with the potential to negatively impact an organization's physical or digital assets (e.g., malware, natural disasters, insider threats, or social engineering).
* **Vulnerability:** A weakness in a system, configuration, process, or human behavior that a threat can exploit (e.g., unpatched software, weak passwords, misconfigured cloud storage, or untrained staff).
  * *Critical Rule:* **Both a threat and an exploitable vulnerability must exist simultaneously for a risk to be present.**
* **Risk:** The likelihood that a specific threat will exploit a vulnerability and the resulting negative impact on the **Confidentiality, Integrity, or Availability (CIA)** of an asset.

### Social Engineering & Human-Layer Mitigation

* **Social Engineering:** Psychological manipulation that exploits human error or trust to bypass technical controls and steal sensitive data (such as credentials or banking details). **Phishing** is the most common delivery mechanism.
* **Vulnerability Mitigation Strategies:**
  * Educating and training staff regularly (security awareness).
  * Enforcing strict access controls (least privilege, Multi-Factor Authentication).
  * Monitoring user and system access continuously for anomalies.
  * Encouraging a blame-free culture for reporting suspicious emails or activities early.

## 2. Asset Classification by Risk Level

Organizations classify data and systems based on sensitivity and the potential impact of unauthorized disclosure, alteration, or loss:

| Classification Tier | Description & Examples | Primary Impact & Protection Priority |
| :--- | :--- | :--- |
| **Low Risk** | Publicly accessible information (e.g., marketing materials, public websites, press releases) | Minimal confidentiality impact; focus remains on **integrity** and **availability** |
| **Medium Risk** | Internal operational records, non-public financial data, internal memos, proprietary workflows | Moderate business disruption or competitive disadvantage if exposed; requires authentication and access controls |
| **High Risk** | **PII** (Personally Identifiable Information), **SPII** (Sensitive PII), protected health/financial records, and legally protected **Intellectual Property (IP)** | Severe legal, regulatory, financial, and reputational harm; requires encryption, strict IAM, DLP, and continuous monitoring |

## 3. Ransomware, Web Layers, and Organizational Impacts

### Ransomware Mechanics

* **Ransomware** is malicious software that encrypts confidential data and locks systems until the victim pays a ransom (typically in cryptocurrency) in exchange for a decryption key.
* Modern ransomware frequently uses **double extortion**: attackers exfiltrate sensitive data *before* encrypting systems, threatening to publish or sell the stolen data on the dark web even if the organization restores from backups.

### The Three Layers of the Web

1. **Surface Web:** The publicly accessible, indexed portion of the internet reachable via standard search engines (e.g., public websites, exposed APIs). Represents an organization's external attack surface.
2. **Deep Web:** Unindexed web content gated behind authentication, paywalls, or private networks (e.g., corporate intranets, cloud portals, private databases, webmail). This is where sensitive internal assets reside.
3. **Dark Web:** Encrypted overlay networks (e.g., Tor) requiring specialized software for access and anonymity. Frequently used by cybercriminals to buy/sell stolen credentials, PII, exploits, and Ransomware-as-a-Service (RaaS).

### Business and Long-Term Organizational Impacts

* **Financial Impact:** Operational downtime losses, incident response and digital forensics expenses, system rebuilding costs, ransom demands, and regulatory non-compliance fines (e.g., GDPR, HIPAA).
* **Identity Theft Exposure:** Compromised PII/SPII leaked or sold on the dark web exposes customers and employees to downstream financial fraud and identity theft, triggering mandatory breach notifications.
* **Reputational & Long-Term Harm:** Loss of customer trust drives churn toward competitors, damages brand equity, and often leads to class-action lawsuits and prolonged regulatory oversight.

## 4. Risk Management Strategies (Risk Treatment)

Once risks are identified and evaluated, leadership selects from four standard strategies to address each risk in alignment with organizational risk appetite:

| Strategy | Core Definition & Mechanism | Practical Example | Critical Exam Distinction |
| :--- | :--- | :--- | :--- |
| **Acceptance** | Acknowledging a risk and taking no further action because the cost of controls outweighs the potential loss or would disrupt business continuity | Accepting minor downtime risk on a low-impact internal intranet page | Must be formally documented and approved by senior leadership (Authorizing Official) |
| **Avoidance** | Eliminating the activity, system, or feature that introduces the risk altogether | Decommissioning a legacy, unpatchable FTP server rather than keeping it online | Removes the risk source completely, often at the expense of business functionality |
| **Transference** | Shifting the financial or operational burden of risk impact to a third party | Purchasing cyber liability insurance or outsourcing card processing to a PCI-DSS compliant provider | **Transfers financial/operational impact, never legal or reputational accountability** |
| **Mitigation** | Implementing administrative, technical, or physical safeguards to reduce risk likelihood or impact | Enforcing MFA, patching vulnerabilities, and segmenting critical networks | Lowers risk to an acceptable threshold; rarely reduces risk to zero |

### Total Risk vs. Residual Risk

$$
\text{Residual Risk} = \text{Total Risk} - \text{Implemented Controls (Mitigation)}
$$

* **Total (Inherent) Risk:** The baseline level of risk present *before* any security controls are applied.
* **Residual Risk:** The remaining risk left over *after* mitigation controls are implemented. Leadership must formally handle residual risk through **Risk Acceptance** (e.g., during NIST RMF Step 5: Authorize).

## 5. The NIST Risk Management Framework (RMF)

Defined in **NIST SP 800-37 Rev. 2**, the **NIST Risk Management Framework (RMF)** is a structured, seven-step lifecycle that integrates security, privacy, and risk management into system development and operations.

### Phase 1: Initial Preparation and Planning

* **Step 0 — Prepare:** Conduct organization-wide readiness activities *before* breaches or system builds occur (defining risk appetite, establishing asset inventories, assigning roles, and identifying common controls).
* **Step 1 — Categorize:** Classify systems and information based on the potential adverse impact (**Low, Moderate, or High**) on **Confidentiality, Integrity, and Availability (CIA)** (guided by FIPS 199 / NIST SP 800-60).
* **Step 2 — Select:** Choose, tailor, and document baseline security and privacy controls (typically from **NIST SP 800-53**) proportional to the system's categorization, and establish a continuous monitoring strategy (e.g., maintaining up-to-date incident response playbooks).

### Phase 2: Execution and Evaluation

* **Step 3 — Implement:** Put security and privacy plans into operational action within the system architecture and processes (e.g., enforcing updated password/MFA policies, network segmentation, and system hardening).
* **Step 4 — Assess:** Independently evaluate and test implemented controls (guided by **NIST SP 800-53A**) to verify they are deployed correctly, operating as intended, and effectively mitigating weaknesses.

### Phase 3: Accountability and Ongoing Oversight

* **Step 5 — Authorize:** A senior executive (**Authorizing Official**) reviews security assessment reports, evaluates residual risk, approves a **Plan of Action and Milestones (POA&M)** to remediate remaining gaps, and grants a formal **Authority to Operate (ATO)**.
* **Step 6 — Monitor:** Continuously observe system operations, control effectiveness, configuration changes, and emerging threats to ensure risk stays within acceptable limits over time.

## 6. Critical Exam & Test Summary (Quick-Reference Cheat Sheet)

### Key Definitions & Rules to Memorize

* **Threat vs. Vulnerability vs. Risk:**
  * *Threat* = External/internal danger (e.g., phishing email).
  * *Vulnerability* = Weakness (e.g., unpatched OS, untrained user).
  * *Risk* = Likelihood $\times$ Impact when a threat exploits a vulnerability. **No vulnerability or no threat = No risk.**
* **CIA Triad:**
  * **Confidentiality:** Preventing unauthorized access (encryption, access controls).
  * **Integrity:** Preventing unauthorized modification (hashing, checksums, change control).
  * **Availability:** Ensuring reliable access for authorized users (backups, redundancy, DDoS protection).
* **Asset Classification Tiers:**
  * **Low:** Public data.
  * **Medium:** Internal operational/financial data.
  * **High:** PII, SPII, and legally protected Intellectual Property (IP).
* **Web Layers Distinction:**
  * **Surface Web:** Indexed, public.
  * **Deep Web:** Unindexed, requires login/authorization (intranets, private portals).
  * **Dark Web:** Anonymous overlay networks requiring special software (Tor); hub for illicit data sales.
* **Four Risk Treatment Strategies (Mnemonic: TAME — Transfer, Avoid, Mitigate, Accept):**
  * **Acceptance:** Take no action to avoid disrupting business; requires formal sign-off for **residual risk**.
  * **Avoidance:** Stop the risky activity/service completely.
  * **Transference:** Shift financial burden (insurance/vendor); **accountability always stays with the organization**.
  * **Mitigation:** Apply controls to reduce likelihood or impact.

### NIST RMF 7-Step Sequence (Must Know in Order)

> **Mnemonic:** **P**eople **C**an **S**ecure **I**nformation **A**lways **A**nd **M**onitor

1. **Prepare** *(Readiness, risk tolerance, asset discovery)*
2. **Categorize** *(Classify Low/Moderate/High impact across CIA)*
3. **Select** *(Choose and tailor NIST SP 800-53 controls & playbooks)*
4. **Implement** *(Deploy controls into production, e.g., password/IAM policies)*
5. **Assess** *(Test whether controls actually work and mitigate weaknesses)*
6. **Authorize** *(Executive accountability, POA&M milestones, formal ATO)*
7. **Monitor** *(Continuous observation of performance, drift, and new threats)*

### Common Exam Question Traps

* *Trap 1 — Confusing Deep Web with Dark Web:* Corporate intranets, online banking portals, and cloud drives are **Deep Web**, not Dark Web. Dark Web specifically requires specialized anonymizing routing software.
* *Trap 2 — Thinking Transference Removes Accountability:* Buying cyber insurance or outsourcing to a cloud vendor transfers *financial loss* or *operational execution*, never legal or reputational accountability.
* *Trap 3 — Treating Compliance or Implementation as Final:* In NIST RMF, **Implement** (Step 3) must always be followed by **Assess** (Step 4) to verify effectiveness *before* an executive can **Authorize** (Step 5) the system.
* *Trap 4 — Overlooking Human Mitigation:* Technical tools alone do not fix social engineering; exams emphasize **user education, access monitoring, least privilege, and incident reporting** as core vulnerability mitigations.