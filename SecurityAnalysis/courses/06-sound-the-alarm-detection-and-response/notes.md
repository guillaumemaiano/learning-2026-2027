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
## IDS, IPS & EDR

### Capability Comparison

| Capability | IDS | IPS | EDR |
| :--- | :---: | :---: | :---: |
| **Scope** | Network | Network | Endpoint (computers, phones, tablets) |
| **Detects malicious activity** | ✓ | ✓ | ✓ |
| **Logs activity** | ✓ | ✓ | ✓ |
| **Generates alerts** | ✓ | ✓ | ✓ |
| **Prevents intrusions** | — | ✓ | ✓ *(automated)* |
| **Performs behavioral analysis (ML/AI)** | — | — | ✓ |

### Tool Overview

| Tool | Role | Key Action | Examples |
| :--- | :--- | :--- | :--- |
| **IDS** *(Intrusion Detection System)* | Passive monitoring | Detects and alerts; **does not block** (analyst investigates and acts) | Zeek, Suricata, Snort, Sagan |
| **IPS** *(Intrusion Prevention System)* | Active prevention | Detects, alerts, and **blocks** traffic (e.g., updates router ACLs) | Suricata, Snort, Sagan *(dual IDS/IPS)* |
| **EDR** *(Endpoint Detection & Response)* | Endpoint defense | Collects endpoint data, runs behavioral analysis, and **automatically stops** suspicious processes | Open EDR, Bitdefender EDR, FortiEDR |

### Alert Detection Categories

| Category | Malicious Activity? | Alert Triggered? | Operational Impact |
| :--- | :---: | :---: | :--- |
| **True Positive** | Yes | Yes | Correct detection; proceed to response |
| **True Negative** | No | No | Normal baseline; no action needed |
| **False Positive** | No | Yes | Wastes analyst time/resources on benign activity |
| **False Negative** | Yes | No | **Dangerous:** real attack goes completely unnoticed |
## Data Packets & Network Protocol Analyzers

* **Data Packet Structure**
  * Basic unit of network data: **Header** (routing details) + **Payload** (actual data) + optional **Footer** (error-checking).
  * Packet inspection gives analysts investigation context to spot unusual traffic patterns and attacks.

* **Network Protocol Analyzers**
  * Capture binary traffic and translate it into human-readable output for monitoring and troubleshooting.
  * **Tools:** Wireshark, tcpdump, TShark.
  * **NIC Requirement:** Must be set to **promiscuous** or **monitoring mode** to capture all visible segment traffic.

* **Packet Captures (PCAP) & Formats**
  * Sniffing produces **pcap** files that analysts can filter (e.g., by IP address).
  * **Capture Libraries/Formats:** **Libpcap** (Unix/Linux/macOS), **WinPcap / Npcap** (Windows), and **PCAPng** (modern format storing both packets and metadata).

  ## CI/CD & DevOps Reading Notes

* **Optimizing logs for a more effective CI/CD pipeline [Best Practices]** — [Coralogix](https://coralogix.com/blog/optimizing-logs-for-a-more-effective-ci-cd-pipeline/)
  * Notes:
* **Implementing AI in CI/CD Pipelines: A Practical Guide** — [Axiom.io](https://blog.axiomio.com/implementing-ai-in-ci-cd-pipelines-a-practical-guide-83466035e3c7)
  * Notes:
* **What is CI/CD? - Continuous Integration, Delivery, and Deployment** — [Threat Intelligence](https://www.threatintelligence.com/blog/continuous-integration-continuous-delivery)
  * Notes:
* **CI/CD & DevOps Pipelines: An Introduction** — [Splunk](https://www.splunk.com/en_us/blog/learn/ci-cd-devops-pipeline.html)
  * Notes: