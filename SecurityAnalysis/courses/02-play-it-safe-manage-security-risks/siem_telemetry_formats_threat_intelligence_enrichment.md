# Technical Guide: Core SIEM Log Formats & Threat Intelligence Enrichment
**Focus:** Syslog vs. NetFlow Telemetry & Threat Intelligence Alert Enrichment  
**Audience:** Security Analysts, Detection Engineers, & Technical Leadership

---

## 1. Core Log Formats: Syslog vs. NetFlow

When investigating security incidents—such as anomalous outbound traffic, lateral movement, or risk score spikes—analysts rely on complementary telemetry formats depending on whether they need **discrete event context** or **network traffic metadata**.

### Syslog (RFC 3164 & RFC 5424)
Syslog is a standardized message transport protocol widely used by network appliances, firewalls, Linux hosts, and security devices to emit text-based event logs.

* **Legacy RFC 3164:** Uses a `<PRI>` header (encoding Facility and Severity), a timestamp, a hostname, and a free-form message body. Because message formats vary across vendors, parsing often relies on regular expressions or vendor-specific field extractors.
* **Modern RFC 5424:** Introduces structured framing (`VERSION`, `TIMESTAMP`, `HOSTNAME`, `APP-NAME`, `PROCID`, `MSGID`), optional key-value `STRUCTURED-DATA` blocks, and explicit UTF-8 `MSG` payloads, supporting more deterministic parsing.
* **Transport & Reliability:** Plain UDP (`514`) provides low-overhead delivery but can drop packets under congestion; TCP or TLS (`6514`) improves delivery reliability and encrypts telemetry in transit.
* **SIEM Role:** Captures discrete state changes and security events (authentication results, firewall allow/deny decisions, administrative configuration changes).

### NetFlow (v5, v9, IPFIX)
NetFlow—alongside related flow export standards such as IPFIX—summarizes **IP network traffic conversations** rather than recording full packet payloads.

* **Flow Tuple & Metrics:** Groups unidirectional or bidirectional traffic by key attributes (typically source/destination IP, source/destination port, IP protocol, ingress/egress interface, and TCP flags/ToS) and records byte counts, packet counts, and start/end timestamps.
* **Hunting & Detection Value:** Even without full packet capture or verbose application logs, flow telemetry helps surface **C2 beaconing intervals, data exfiltration volume spikes, port scanning, and east-west lateral movement** across network segments.
* **SIEM / Analytics Role:** High-volume flow data is frequently aggregated, filtered, or enriched with asset, ASN, or GeoIP context in a telemetry pipeline or network analytics layer so high-signal anomalies surface in SIEM investigations cost-effectively.

### Comparison: Syslog vs. NetFlow / IPFIX

| Dimension | Syslog | NetFlow / IPFIX |
| :--- | :--- | :--- |
| **Primary Focus** | Discrete system, authentication, and security events | Network traffic conversation metadata & volume |
| **Typical Payload** | Text or structured event strings (auth, firewall action, audit) | Flow records (5-tuple, bytes, packets, duration, flags) |
| **Transport** | UDP (`514`), TCP, or TLS (`6514`) | Typically UDP (e.g., `2055`, `9996`, `4739`) to a flow collector |
| **Key Detection Strength** | Policy violations, failed logons, configuration changes | C2 beaconing, data transfer spikes, scanning, lateral spread |

---

## 2. How SIEMs Use Threat Intelligence to Enrich Alerts

Raw logs show *what* happened internally (for example, `10.24.8.15` connecting to `198.51.100.42:443`). **Threat intelligence feeds**—ingested via protocols or formats such as STIX/TAXII, CSV/JSON lists, or threat APIs—provide external context on whether `198.51.100.42` is associated with malware, phishing, or command-and-control (C2) infrastructure.

### Ingestion-Time vs. Detection / Search-Time Enrichment
* **Ingestion / Pipeline Enrichment:** Attaches threat context (IOC match flags, reputation scores, ASN/GeoIP attributes) as logs stream into the SIEM or preprocessing pipeline. This accelerates downstream searches and supports early filtering or risk scoring, though rapidly changing indicators can age if enrichment happens only at ingest.
* **Detection / Lookup Enrichment:** Joins incoming or scheduled query results against live or synced threat tables and APIs during rule evaluation. This allows newly published indicators to be checked against recent or historical telemetry, at the cost of additional query or lookup overhead.

### Context Added to Alerts
Enriched alerts give analysts actionable context rather than a bare indicator match:
* **Indicator Metadata:** IOC type (IP, domain, file hash, URL), feed source, confidence score, and observation timestamps.
* **Threat Attribution:** Associated threat actor, malware family, campaign, or MITRE ATT&CK technique mapping.
* **Internal Asset & Identity Context:** Host criticality (e.g., domain controller or production server vs. standard workstation), account privilege level, and fleet-wide prevalence (distinguishing isolated hits from broader campaigns).

### Tuning & Reducing False Positives
Raw threat feeds can generate high noise if applied without tuning. Resilient SIEM detection workflows pair IOC matching with:
* **Allowlists:** Excluding known benign infrastructure such as major CDNs, cloud providers, or approved SaaS endpoints.
* **Confidence & Aging Thresholds:** Accounting for indicator decay where shared IPs or dynamic infrastructure are reassigned over time.
* **Multi-Signal Correlation:** Requiring corroborating signals—such as an anomalous process execution, unusual port, or off-hours activity—alongside the IOC match before elevating alert severity.

---

## 3. Next Steps for Practice
* **Schema & Rule Exercise:** Map sample RFC 5424 syslog and flow fields into a normalized schema, then write a detection rule joining network or DNS events against an IOC lookup table.
* **Alert Fidelity Tuning:** Build logic that lowers noise on low-confidence or high-churn indicators while raising priority when a match involves a critical asset or privileged identity.