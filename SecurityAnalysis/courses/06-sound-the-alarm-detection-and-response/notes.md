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

* **Implementing AI in CI/CD Pipelines: A Practical Guide** — [Axiom.io](https://blog.axiomio.com/implementing-ai-in-ci-cd-pipelines-a-practical-guide-83466035e3c7)

* **What is CI/CD? - Continuous Integration, Delivery, and Deployment** — [Threat Intelligence](https://www.threatintelligence.com/blog/continuous-integration-continuous-delivery)
  
* **CI/CD & DevOps Pipelines: An Introduction** — [Splunk](https://www.splunk.com/en_us/blog/learn/ci-cd-devops-pipeline.html)

## Indicators of Compromise (IoC) vs. Indicators of Attack (IoA)

* **Indicator of Compromise (IoC):** Post-event forensic evidence suggesting a potential incident (the *who* and *what*).
  * *Examples:* Malware filenames, specific IP addresses contacted.
  * *Caveat:* Not always proof of an attack—can stem from human error, malfunctions, or non-security causes.
* **Indicator of Attack (IoA):** Real-time behavioral evidence indicating an active or unknown incident, focusing on methods and intent (the *why* and *how*).
  * *Example:* A process initiating a network connection (while its filename and destination IP are the **IoCs**).
* **Pyramid of Pain (David J. Bianco):** Ranks types of IoCs by how much defensive value they provide (and how costly they are for attackers to change) to improve incident detection and response.

```mermaid
flowchart TB
    subgraph L1 [" "]
        direction LR
        A1["TTPs"]:::pink --- B1["TOUGH"]:::ivory
    end
    subgraph L2 [" "]
        direction LR
        A2["Tools"]:::pink --- B2["CHALLENGING"]:::ivory
    end
    subgraph L3 [" "]
        direction LR
        A3["Network/ Host Artifacts"]:::pink --- B3["ANNOYING"]:::ivory
    end
    subgraph L4 [" "]
        direction LR
        A4["Domain Names"]:::pink --- B4["SIMPLE"]:::ivory
    end
    subgraph L5 [" "]
        direction LR
        A5["IP Addresses"]:::pink --- B5["EASY"]:::ivory
    end
    subgraph L6 [" "]
        direction LR
        A6["Hash Values"]:::pink --- B6["TRIVIAL"]:::ivory
    end

    L1 ~~~ L2 ~~~ L3 ~~~ L4 ~~~ L5 ~~~ L6

    classDef pink fill:#D86A90,stroke:#B84D73,stroke-width:1px,color:#FFFFF0,font-weight:bold;
    classDef ivory fill:#FFFFF0,stroke:#D86A90,stroke-width:1px,color:#8A2D4F,font-weight:bold;
```
````[cite: 1]

## Pyramid of Pain (IoC Tiers)

* Maps IoC types to attacker "pain" (cost/difficulty to adapt when blocked); higher tiers impose the hardest disruption.
* **Hash values:** Unique malware/file identifiers.
* **IP addresses:** Network endpoints (e.g., `2606:50c0:8000::153`).
* **Domain names:** Hostnames/URLs (e.g., `flyingfortressgames.com`).
* **Network artifacts:** Protocol-level evidence (e.g., `User-Agent` strings).
* **Host artifacts:** Endpoint evidence (e.g., malware-created filenames).
* **Tools:** Software used in attacks (e.g., John the Ripper).
* **TTPs:** Attacker behavior—hardest to detect (**Tactics** = high-level goals, **Techniques** = methods, **Procedures** = granular execution).