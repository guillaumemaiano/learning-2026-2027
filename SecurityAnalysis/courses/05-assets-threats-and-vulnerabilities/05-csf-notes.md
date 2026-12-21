# NIST Cybersecurity Framework (CSF) — Trap-Proof Cheat Sheet

## 1. The 3 Core Components (The #1 Exam Trap)

| Component | 1-Word Job | What It Actually Is | Exam Trigger Words | Not To Be Confused With |
| :--- | :--- | :--- | :--- | :--- |
| **Core** | **Menu** | A taxonomy of cybersecurity outcomes organized into Functions, Categories, and Subcategories. It describes desired outcomes, not a prescribed checklist of actions. | *"desired outcomes," "activities," "catalog," "what to achieve"* | **Tiers** (doesn't characterize how rigorously risk is managed) |
| **Tiers** | **Yardstick** | Four levels characterizing the rigor of cybersecurity risk governance and management practices, from Partial to Adaptive. | *"risk-informed," "repeatability," "adaptive," "organization-wide risk management"* | **Core** (doesn't list outcomes) or **Profiles** (doesn't define target outcomes) |
| **Profiles** | **Gap Map** | A description of an organization's current and/or target cybersecurity posture, based on selected Core outcomes. Comparing Current and Target Profiles reveals gaps. | *"current state," "target state," "roadmap," "gap analysis," "business needs"* | **Tiers** (Profiles describe which outcomes are currently achieved or desired; Tiers characterize the rigor of risk governance and management practices) |

**Important:** Tiers are not conventional maturity levels. They can be applied to Organizational Profiles to characterize cybersecurity risk governance and management practices.

---

## 2. The Functions (CSF 1.1 vs. CSF 2.0)

*Note: Older courses and exam banks may test the **5 Functions** of CSF 1.1, while CSF 2.0 uses **6 Functions**, adding Govern.*

- **Govern (GV)** *(CSF 2.0)* — Establish and oversee cybersecurity risk strategy, policies, roles, accountability, organizational context, and supply chain risk management.
  - *Trap:* Leadership, policy, accountability, oversight, and risk strategy → **Govern**, not Identify.

- **Identify (ID)** — Understand cybersecurity risks through asset and data inventories, software, vulnerabilities, suppliers, and business context.
  - *Trap:* Inventory, asset list, risk assessment, business context → **Identify**.

- **Protect (PR)** — Implement safeguards to manage cybersecurity risks, including access control, authentication, encryption, security awareness, and technology protection.
  - *Trap:* Safeguard, harden, prevent, limit impact → **Protect**.
  - *Nuance:* Backups and resilience can support both Protect and Recover.

- **Detect (DE)** — Identify possible cybersecurity attacks, compromises, and anomalies through monitoring, analysis, and alerting.
  - *Trap:* Monitor, discover, alert, identify suspicious activity → **Detect**.

- **Respond (RS)** — Manage detected cybersecurity incidents through analysis, containment, mitigation, coordination, and communications.
  - *Trap:* Incident handling, contain, isolate, mitigate, notify stakeholders → **Respond**.

- **Recover (RC)** — Restore affected assets and operations, coordinate recovery activities, and communicate recovery progress.
  - *Trap:* Restore operations, resume services, recovery communications → **Recover**.

**Important:** The six Functions operate concurrently and continuously. They are not a mandatory sequential incident lifecycle.

---

## 3. The 4 Implementation Tiers (Quick Ladder)

| Tier | Official Name | Key Characteristics | Exam Shortcut |
| :--- | :--- | :--- | :--- |
| **1** | Partial | Informal, reactive, ad hoc risk management; limited organizational awareness. | Ad hoc |
| **2** | Risk Informed | Management-approved risk practices, but not consistently implemented across the organization. | Approved, inconsistent |
| **3** | Repeatable | Formal, consistently implemented organization-wide risk management policies and practices. | Formal, organization-wide |
| **4** | Adaptive | Continuously improves and adapts risk management practices based on changing risks, lessons learned, and evolving information. | Adaptive, continuous improvement |

*Exam shortcut:* **Ad hoc = 1** | **Approved but inconsistent = 2** | **Formal and repeatable = 3** | **Adaptive and continuously improving = 4**.

**Trap:** Tier 4 does not require predictive indicators or real-time threat sharing as specific mandatory criteria.

**Trap:** Tier 3 is not defined simply by policies being regularly updated.

**Trap:** Higher Tiers are not automatically better for every organization. The appropriate Tier depends on business objectives, threats, legal and regulatory requirements, risk tolerance, and available resources.

---

## 4. Classic Multiple-Choice Distractor Rules

- **Voluntary vs. Mandatory:** The NIST CSF is generally voluntary guidance, not a universally binding regulation. Organizations may nevertheless be required to use or comply with it through specific laws, contracts, or other applicable requirements.

- **Tiers ≠ Compliance:** Moving from Tier 1 to Tier 4 is not a universal requirement. Organizations select an appropriate target based on their cybersecurity risk management needs.

- **Tiers ≠ Conventional Maturity Levels:** Tiers characterize the rigor and integration of cybersecurity risk governance and management practices, not a simple technical maturity score.

- **Categories vs. Subcategories:** Categories group related cybersecurity outcomes. Subcategories describe more specific technical and management outcomes within a Category.

- **Core ≠ Controls Checklist:** The Core describes cybersecurity outcomes, not mandatory implementation steps or prescribed technologies. Organizations choose how to achieve the outcomes.

- **Profiles ≠ Tiers:** Profiles describe current and desired cybersecurity outcomes. Tiers characterize the rigor of the risk governance and management practices associated with them.

- **CSF 1.1 vs. CSF 2.0:** CSF 1.1 has five Functions; CSF 2.0 has six. Govern was added in CSF 2.0, and some existing Categories and Subcategories were reorganized.

### Official References

- [NIST Cybersecurity Framework 2.0 — CSWP 29](https://doi.org/10.6028/NIST.CSWP.29)
- [NIST CSF Frequently Asked Questions](https://www.nist.gov/cyberframework/faqs)
- [NIST SP 1301 — Organizational Profiles](https://doi.org/10.6028/NIST.SP.1301)
- [NIST SP 1302 — Using CSF Tiers](https://doi.org/10.6028/NIST.SP.1302)

### AI suggestions I think are worth noting

NIST CSF 2.0 evaluates each Tier across two separate axes—cybersecurity risk governance (*Govern*) and cybersecurity risk management (the other five Functions)—and moves Supply Chain Risk Management from *Identify* (`ID.SC`) to *Govern* (`GV.SC`), which can trip up learners using older 1.1 question banks. It also distinguishes between Organizational Profiles and sector-wide Community Profiles, while expanding the Core to 6 Functions, 22 Categories, and 106 Subcategories.