## Module 6: Detection & Response — Core Foundations

* **Incident Response (IR) Lifecycle (NIST)**
  * A standardized, **cyclical** process focused on detection, response, and recovery.
  * **Phases:** Preparation → Detection & Analysis → Containment, Eradication & Recovery → Post-Incident Activity.

* **Event vs. Security Incident**
  * **Event:** Any observable occurrence on a network or device (e.g., a routine password reset).
  * **Security Incident:** An event that violates security policy or unlawfully compromises confidentiality, integrity, or availability (CIA).

* **Investigation & Documentation**
  * **The Five W's:** *Who* triggered it, *what* happened, *when* it occurred, *where* it occurred, and *why*.
  * **Incident Handler's Journal:** Ongoing log used to track actions, timelines, and evidence throughout investigation and reporting.


## CSIRT

  * **CSIRT (Computer Security Incident Response Team)**
  * **Purpose:** Dedicated team for incident management, recovery, support resources, and preventing recurrence.
  * **Cross-Functional Coordination:** Works with non-security departments as needed (e.g., Legal for breaches, PR for mandatory disclosures).
  * **Naming Variations:** Also called **IHT** (Incident Handling Team) or **SIRT** (Security Incident Response Team); can be crisis-only or embedded inside a **SOC**.

* **Core Incident Response Roles**
  * **Security Analyst:** Detects alerts, assesses criticality, resolves minor issues, and escalates severe threats.
  * **Technical Lead** *(sometimes Ops Lead)*: Directs high-criticality incidents through their technical lifecycle.
  * **Incident Coordinator:** Tracks tasks and manages inter-team communication.

## Deeper Delves

  * **Google Cloud Identity Security Blog** (`https://cloud.google.com/blog/products/identity-security`)
  * *Access status:* Blocked/unavailable to fetch directly (no summary extracted from this URL).
  * *Test relevance:* General IAM/identity-security updates; low standalone exam value unless tied to specific course scenarios.

* **CISA Cyber Career Pathways Tool (NICCS)** (`https://niccs.cisa.gov/tools/cyber-career-pathways-tool`)
  * Maps roles to the **NICE Framework** (NIST, v2.2.0 data as of July 2026) across five categories: **OG** (Oversight & Governance), **DD** (Design & Development), **IO** (Implementation & Operation), **PD** (Protection & Defense), and **IN** (Investigation).
  * Highlights **On Ramps / Off Ramps** (stepping-stone roles), **Secondary Work Roles**, **Federal Core** TKS (tasks, knowledge, skills) filters, and role-to-role comparison.
  * Includes **TryCyber** hands-on micro-challenges across IR, Defensive Cybersecurity, Vulnerability Analysis, Threat Analysis, Digital Evidence Analysis, Architecture, and related tracks.
  * *Note:* Cyberspace Intelligence/Effects moved to the **DoD Cyber Workforce Framework (DCWF)**.

  ## Incident Response Plans

* **Purpose & Customization**
  * Establishes formal, consistent procedures for rapid threat response and meeting regulatory reporting deadlines.
  * Tailored to an organization's size, structure, culture, and operational needs.

* **Core Elements**
  * Step-by-step response procedures for each incident lifecycle phase.
  * Critical reference documentation: network diagrams, logging details, asset inventories, and contact lists.

* **Testing & Maintenance**
  * Regularly validated via tabletop exercises and simulations so team members know their roles.
  * Continuously reviewed to close gaps, refine procedures, and maintain regulatory compliance.

  ## Incident Response Documentation

* **Definition & Types**
  * Recorded guidance and records (digital text, audio, video, or handwritten notes) tailored to organizational and legal requirements.
  * **Common artifacts:** Playbooks, incident handler's journals, security policies, response plans, and final incident reports.

* **Why It Matters**
  * Clear, consistent, and accurate records reduce confusion and support fast, decisive action during high-stress incidents.
  * Unclear or poorly structured documentation degrades response effectiveness.

* **Common Tools**
  * **Writing & Notes:** Google Docs, OneNote, Evernote, Notepad++.
  * **Tracking & Capture:** Ticketing systems (e.g., Jira), spreadsheets (e.g., Google Sheets), cameras, and audio recorders.
  * **Markdown in Version Control** hello, here I am.
