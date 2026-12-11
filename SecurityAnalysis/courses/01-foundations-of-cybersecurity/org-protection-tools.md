---
title: "International Cybersecurity Services and Tools"
author: "Guillaume Maiano"
orcid: "0009-0004-7782-1031"
date: "2026-12-11"
context: "Technical-Academic & Cybersecurity Notes"

# Comparative research into publicly available cybersecurity services,
# institutional resources and tools across international ecosystems.
# Primarily personal working notes; shared for the benefit of others.
---

# Security Analyst Toolkit

## 1. Core concepts

Security analysts use several categories of tools and procedures to monitor systems, investigate incidents and preserve evidence.

### Security Information and Event Management (SIEM)

A SIEM system collects and analyses log data from an organisation's infrastructure.

Its primary functions are:
- Centralising security logs.
- Identifying suspicious activity.
- Generating alerts based on predefined rules and detection logic.
- Providing dashboards for investigation and monitoring.

SIEM solutions can be hosted on-premises or in the cloud. The choice depends on organisational requirements, infrastructure, expertise and operational constraints.

### Network protocol analysers

Network protocol analysers, commonly called packet sniffers, capture and inspect network traffic.

They help security analysts:
- Examine communications between systems.
- Identify suspicious network activity.
- Investigate connectivity and protocol issues.
- Support incident response and forensic investigations.

### Playbooks

A playbook is a documented procedure describing how to perform a specific operational or security-related task.

Playbooks help ensure that analysts follow consistent, repeatable and auditable processes.

Examples include:
- Incident response.
- Evidence collection.
- Chain of custody.
- Evidence preservation.

> **Note:** The original material conflates chain of custody and evidence preservation with the playbooks themselves. They are forensic processes that playbooks document and operationalise.

## 2. Practical examples

### Example A — SIEM investigation

An organisation receives an alert indicating suspicious authentication activity.

A security analyst uses the SIEM dashboard to:
1. Identify the affected account.
2. Examine authentication logs.
3. Correlate events from different systems.
4. Determine whether the activity is malicious.
5. Document findings and initiate the appropriate response.

### Example B — Digital forensic investigation

A medical practice suffers a security breach. An incident response team is appointed to investigate the incident and provide evidence to the organisation's cybersecurity insurer.

The investigation requires two important procedures.

#### Chain of custody

The chain of custody documents the possession, transfer and handling of collected evidence.

It establishes:
- Who collected the evidence.
- When and where it was collected.
- Who accessed or transferred it.
- Why it was accessed or transferred.
- How its integrity was maintained.

Every transfer or change of custody must be documented.

#### Evidence preservation

Digital evidence can be fragile or volatile. Improper handling can modify or destroy information needed for an investigation.

Analysts must:
1. Identify evidence requiring preservation.
2. Follow the order of volatility.
3. Preserve original evidence.
4. Create forensic copies where appropriate.
5. Conduct analysis using copies rather than modifying the original evidence.

The order of volatility establishes the priority in which different types of digital evidence should be collected, from most volatile to least volatile.

## 3. Glossary

| Term | Definition |
| :--- | :--- |
| **SIEM** | Security Information and Event Management; a system for collecting and analysing security logs. |
| **Log** | A record of an event occurring within a system or infrastructure. |
| **Dashboard** | A visual interface presenting organised operational or security information. |
| **Packet sniffer** | A tool that captures and analyses network traffic. |
| **Playbook** | A documented procedure for performing a specific operational task. |
| **Chain of custody** | Documentation tracking evidence possession, access and transfers. |
| **Digital evidence** | Information collected from digital devices or systems for investigative purposes. |
| **Volatile data** | Data that may disappear when a system or device loses power or changes state. |
| **Order of volatility** | The prioritisation sequence for collecting digital evidence according to its volatility. |
| **Forensic copy** | A copy of digital evidence created for examination while preserving the original. |

## 4. Expand your research

The following resources provide additional information and practical tools.

| Resource | Subject |
| :--- | :--- |
| **Google Cybersecurity Action Team — Threat Horizons Reports** | Strategic threat intelligence and cloud security. |
| **CISA — Free Cybersecurity Services and Tools** | Cybersecurity services, defensive tools and open-source resources. |

### World Options

> https://services.google.com/fh/files/blogs/gcat_threathorizons_full_sept2022.pdf

##### United States
- **CISA** — Cybersecurity and Infrastructure Security Agency.
  - [No-Cost Cybersecurity Services and Tools](https://www.cisa.gov/resources-tools/resources/no-cost-cybersecurity-services-and-tools)
  - [Known Exploited Vulnerabilities (KEV)](https://www.cisa.gov/known-exploited-vulnerabilities-catalog)
  - [Cybersecurity Advisories](https://www.cisa.gov/news-events/cybersecurity-advisories)

##### European Union
- **ENISA** — European Union Agency for Cybersecurity.
  - [Official website](https://www.enisa.europa.eu/)
  - [European Vulnerability Database (EUVD)](https://euvd.enisa.europa.eu/)
  - [European CSIRTs Network](https://www.enisa.europa.eu/topics/csirts-in-europe)
  - National cybersecurity organisations directory.

##### France
- **ANSSI** — Agence nationale de la sécurité des systèmes d'information.
  - [MesServicesCyber](https://messervices.cyber.gouv.fr/)
  - [MonAideCyber](https://messervices.cyber.gouv.fr/services/mon-aide-cyber)
  - [CERT-FR](https://www.cert.ssi.gouv.fr/)
  - [ANSSI GitHub](https://github.com/ANSSI-FR)

##### Other European National Organisations

| Country | Organisation |
|---|---|
| Germany | BSI / CERT-Bund |
| Spain | INCIBE |
| Netherlands | NCSC-NL |
| Luxembourg | CIRCL |
| Finland | NCSC-FI |
| Poland | CERT Polska |

##### China
- **CNCERT/CC** — China National Computer Network Emergency Response Technical Team / Coordination Center.
  - [Official website](https://www.cert.org.cn/)
- **CNVD** — China National Vulnerability Database.
  - [Official website](https://www.cnvd.org.cn/)
- **CNNVD** — China National Information Security Vulnerability Database.
  - [Official website](https://www.cnnvd.org.cn/)