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
<svg viewBox="0 0 640 310" width="100%" style="max-width:640px;font-family:system-ui,sans-serif" role="img" aria-label="Pyramid of Pain">
  <defs>
    <clipPath id="pyr">
      <polygon points="220,12 420,298 20,298"/>
    </clipPath>
  </defs>
  <g clip-path="url(#pyr)">
    <rect x="0" y="12"  width="440" height="48" fill="#f4a6c1"/>
    <rect x="0" y="60"  width="440" height="48" fill="#ee8eb0"/>
    <rect x="0" y="108" width="440" height="48" fill="#e7759e"/>
    <rect x="0" y="156" width="440" height="48" fill="#df5c8b"/>
    <rect x="0" y="204" width="440" height="48" fill="#d44578"/>
    <rect x="0" y="252" width="440" height="48" fill="#c43266"/>
  </g>
  <g fill="#fffff0" font-weight="700" font-size="14" text-anchor="middle">
    <text x="220" y="42">TTPs</text>
    <text x="220" y="90">Tools</text>
    <text x="220" y="138">Network / Host</text>
    <text x="220" y="186">Domain Names</text>
    <text x="220" y="234">IP Addresses</text>
    <text x="220" y="282">Hash Values</text>
  </g>
  <g fill="#fffff0" stroke="#c43266" stroke-width="1.5" font-weight="700" font-size="12">
    <rect x="335" y="24"  width="115" height="24" rx="3"/><text x="392" y="41" text-anchor="middle" fill="#7a1c40" stroke="none">TOUGH</text>
    <rect x="368" y="72"  width="145" height="24" rx="3"/><text x="440" y="89" text-anchor="middle" fill="#7a1c40" stroke="none">CHALLENGING</text>
    <rect x="401" y="120" width="125" height="24" rx="3"/><text x="463" y="137" text-anchor="middle" fill="#7a1c40" stroke="none">ANNOYING</text>
    <rect x="434" y="168" width="110" height="24" rx="3"/><text x="489" y="185" text-anchor="middle" fill="#7a1c40" stroke="none">SIMPLE</text>
    <rect x="467" y="216" width="105" height="24" rx="3"/><text x="519" y="233" text-anchor="middle" fill="#7a1c40" stroke="none">EASY</text>
    <rect x="500" y="264" width="115" height="24" rx="3"/><text x="557" y="281" text-anchor="middle" fill="#7a1c40" stroke="none">TRIVIAL</text>
  </g>
</svg>

## Pyramid of Pain (IoC Tiers)

* Maps IoC types to attacker "pain" (cost/difficulty to adapt when blocked); higher tiers impose the hardest disruption.
* **Hash values:** Unique malware/file identifiers.
* **IP addresses:** Network endpoints (e.g., `2606:50c0:8000::153`).
* **Domain names:** Hostnames/URLs (e.g., `flyingfortressgames.com`).
* **Network artifacts:** Protocol-level evidence (e.g., `User-Agent` strings).
* **Host artifacts:** Endpoint evidence (e.g., malware-created filenames).
* **Tools:** Software used in attacks (e.g., John the Ripper).
* **TTPs:** Attacker behavior—hardest to detect (**Tactics** = high-level goals, **Techniques** = methods, **Procedures** = granular execution).

### IoC Analysis Tools

| Tool | URL | Description |
| :--- | :--- | :--- |
| **VirusTotal** | [virustotal.com](https://www.virustotal.com/) | Free (non-commercial) service to analyze suspicious files, domains, URLs, and IP addresses and check related IoCs; **all uploads are shared publicly** (avoid submitting personal data). |
| **Jotti's malware scan** | [virusscan.jotti.org](https://virusscan.jotti.org/) | Free service scanning suspicious files across multiple AV engines; submissions are limited (up to 5 files at once, 250 MB/file) and shared with AV vendors. |
| **urlscan.io** | [urlscan.io](https://urlscan.io/) | Free URL/website sandbox scanner generating detailed reports on page behavior, requests, and indicators. |
| **MalwareBazaar** | [bazaar.abuse.ch](https://bazaar.abuse.ch/) | Free community repository (by abuse.ch/Spamhaus) for sharing and researching malware samples and threat intelligence. |

### VirusTotal Report Sections

| Section | What It Shows |
| :--- | :--- |
| **Vendors' ratio & Community score** | Header scores: total security vendors flagging the IoC as malicious, plus a community-input score (higher values generally indicate higher likelihood of malice). |
| **Detection** | Individual verdicts from third-party security vendors (e.g., *malicious*, *suspicious*, *unsafe*). |
| **Details** | Static analysis metadata: hashes, file types/sizes, headers, creation time, and first/last submission timestamps. |
| **Relations** | Connected IoCs linked to the artifact (e.g., contacted URLs, domains, IPs, and dropped files for executables). |
| **Behavior** | Dynamic/sandboxed execution activity: detected tactics/techniques, network traffic, registry/filesystem changes, and processes. |
| **Community** | Comments, notes, and threat insights posted by security researchers and community members. |

## Chain of Custody

* **Purpose:** Tracks possession/control from collection to guarantee evidence integrity, reliability, and legal admissibility.
* **Handling & Hashing:** Write-protect media (e.g., hard drives) and log cryptographic hashes to detect tampering.
* **Transfer Log:** Record artifact description, date/time, handler names, and transfer reason for every handoff.
* **Broken Chain:** Gaps, errors, or inconsistencies undermine credibility and can render evidence inadmissible in court.

## Security Documentation Principles

* **Know your audience:** Match depth and jargon to the reader (e.g., technical detail for a SOC manager vs. business impact for a CEO).
* **Be concise:** State the objective upfront and use brief executive summaries so reports are skimmable and actually used.
* **Update regularly:** Revise docs and incident response plans as threats evolve and after post-incident reviews expose process gaps.

## Triage Process

1. **Receive and assess:** Take in the alert/report and evaluate initial details.
2. **Assign priority:** Categorize urgency and potential impact.
3. **Collect and analyze:** Gather relevant evidence/IoCs and investigate further.

```mermaid
flowchart LR
    A["1. Receive & Assess"]:::step1 --> B["2. Assign Priority"]:::step2 --> C["3. Collect & Analyze"]:::step3

    classDef step1 fill:#f4a6c1,stroke:#c43266,stroke-width:1.5px,color:#4a1026,font-weight:bold;
    classDef step2 fill:#e7759e,stroke:#a62655,stroke-width:1.5px,color:#fffff0,font-weight:bold;
    classDef step3 fill:#c43266,stroke:#7a1c40,stroke-width:1.5px,color:#fffff0,font-weight:bold;
```

## Business Continuity Planning (BCP)

* **BCP vs. DRP**
  * **BCP:** Documents procedures to keep business operations running during a disruption and quickly restore critical functions.
  * **DRP (Disaster Recovery Plan):** Focuses specifically on restoring information systems after major technical or natural disasters.

* **Operational Impacts**
  * Major incidents (e.g., ransomware) can encrypt critical data and disable essential services (e.g., healthcare records).
  * Large-scale disruptions to critical infrastructure cause legal, financial, and reputational damage, and can affect public safety or national security.

* **Site Resilience Strategies** *(redundant locations for network/data center availability)*
  * **Hot site:** Immediately available duplicate.
  * **Warm site:** Configured, requires some setup time.
  * **Cold site:** Basic infrastructure only; requires substantial work to become operational.

## Post-Incident Reviews

> I compare that to Bug Reviews, but 

### Module 1 — The Premise (2 min)
* A bug review assumes a **local defect**; a post-incident review assumes **systemic coupling**—whether the failure was adversarial, logistical, or PM-driven.
* Don't start with *"Which line/step failed?"* Start with *"Which handoff, assumption, or control failed to contain it?"*

### Module 2 — What You Reuse (1 min)
* Keep the mechanics: blameless tone, pre-sent agenda, moderator + scribe, ~2-week window, prioritized backlog.
* **Trap:** Assuming identical ceremony means identical failure modes.

### Module 3 — Running the Room Differently (3 min)
* **Expand the roster:** Include the people who *own the dependencies*—suppliers, ops, scheduling/PM, legal/comms, security—not just the team that shipped the artifact.
* **Separate chronology from attribution:** Lock timestamps, dependencies, and state changes before debating why a plan, buffer, or control missed.
* **Audit all four layers:**
  * **Prevention:** specs, buffers, contracts, configs, training.
  * **Detection:** leading indicators, telemetry, escalation thresholds.
  * **Response:** playbooks, decision authority, fallback routes.
  * **Exposure:** downstream commitments, compliance, third-party blast radius.

### Module 4 — Writing the Output (2 min)
* **Top (non-technical / exec):** 5 W's, operational/financial impact, obligations, residual risk.
* **Body/Appendix (operators):** exact timeline, evidence, blind spots, verified changes.
* **Exit test:** If every action item is just a patch, a reroute, or a rescheduled ticket, you didn't fix the system that let it cascade.

### Governance Note: "Blameless" Isn't Immunity

In low-stakes software, blame is mostly social. In security—just like aviation and finance—a bad config, missed patch, or exposed secret **can** end in termination, contract loss, regulatory fines, or prosecution.

* **In-scope (Blameless Track):** Reconstructing how the failure happened, where controls failed, and what must change.
* **Out-of-scope (Escalation Tracks):** Fraud, malice, cover-ups, gross negligence, or legal/regulatory violations route to Legal, Audit, HR, or authorities.
* **Operational rule:** Never ask the debrief to adjudicate guilt; if you need conduct findings, run them in a separate process with proper counsel and evidentiary rules.

## Log Management

* **Fundamentals & Sources:** Captures system/network events (*who, what, when, where, why*) from network gear, OSes, applications, and security tools (e.g., AV).
* **Lifecycle & Overlogging:** Covers collection, storage, analysis, and disposal; **overlogging** inflates storage costs, hurts performance, and buries critical signals.
* **Retention & Integrity:** Must meet regulatory retention rules (e.g., HIPAA, FISMA, PCI DSS) and ship to **centralized/dedicated servers** to stop local tampering.

## Common Log Formats

* **JSON:** Lightweight key-value format (`{}` objects, `[]` arrays) favored by web and cloud services for structured parsing.
* **Syslog:** Protocol, forwarding transport, and native Unix format combining priority, header (timestamp/host), structured data, and message.
* **XML:** Verbose, hierarchical tag-and-attribute format common on Windows for nested event records.
* **CSV:** Positional comma-separated rows; compact, but fragile if headers are missing or schemas drift.
* **CEF:** Pipe-delimited (`|`) security format with fixed header fields (vendor, product, version, signature ID, name, severity), key-value extensions, and often a Syslog prefix.