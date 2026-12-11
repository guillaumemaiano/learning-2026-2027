# Security Tooling & Core Concepts

## Scripting & Data Querying
* **Automation (Python):** Eliminate manual overhead and human error on repetitive security tasks via scripting.
* **Data Access (SQL):** Standard relational database interface for querying, manipulating, and managing high-volume datasets.

## Operating Systems & CLI
* **OS Abstraction:** Hardware-to-user interface layer (Linux, macOS, Windows).
* **Linux & CLI:** Open-source OS utilizing text-based shell interfaces (CLI) for direct, scriptable system control and execution.

## Application & Network Defense
* **Web Vulnerabilities:** Exploitable attack surfaces in web apps (leading to RCE, unauthorized access, or exfiltration). Tracked via the **OWASP Top 10**.
* **Endpoint Protection (AV / Anti-Malware):** Host-level defense utilizing signature/heuristic memory and file scanning to block and remediate malicious payloads.
* **Intrusion Detection Systems (IDS):** Passive network/host monitoring. Performs packet-level inspection to flag anomalous behavior, unauthorized access, and exfiltration attempts.

## Cryptography & Offensive Validation
* **Encryption vs. Encoding:** 
  * *Encryption:* Enforces **confidentiality** by transforming plaintext into ciphertext via cryptographic keys.
  * *Encoding:* Ensures **interoperability/transport** across heterogeneous systems using reversible, public algorithms (no secrecy).
* **Penetration Testing:** Authorized, simulated adversarial attacks against infrastructure, apps, and processes to uncover exploitable attack vectors before threat actors do.


> https://owasp.org/projects/top-ten