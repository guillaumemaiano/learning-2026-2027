A vulnerability is a weakness that can be exploited by a threat. Therefore, organizations need to regularly inspect for vulnerabilities within their systems. Some vulnerabilities include:

ProxyLogon: A pre-authenticated vulnerability that affects the Microsoft Exchange server. This means a threat actor can complete a user authentication process to deploy malicious code from a remote location.

ZeroLogon: A vulnerability in Microsoft’s Netlogon authentication protocol. An authentication protocol is a way to verify a person's identity. Netlogon is a service that ensures a user’s identity before allowing access to a website's location.

Log4Shell: Allows attackers to run Java code on someone else’s computer or leak sensitive information. It does this by enabling a remote attacker to take control of devices connected to the internet and run malicious code.

PetitPotam: Affects Windows New Technology Local Area Network (LAN) Manager (NTLM). It is a theft technique that allows a LAN-based attacker to initiate an authentication request.

Security logging and monitoring failures: Insufficient logging and monitoring capabilities that result in attackers exploiting vulnerabilities without the organization knowing it

Server-side request forgery: Allows attackers to manipulate a server-side application into accessing and updating backend resources. It can also allow threat actors to steal data.


##  Foundational OWASP security principles

### Limiting Vulnerabilities and Access

Minimize attack surface area: Reduce potential entry points and vulnerabilities by restricting access, disabling unnecessary features, and enforcing strong passwords.
Principle of least privilege: Grant users only the minimum access level necessary for their daily tasks to limit breach impact.

### Multi-Layered and Distributed Controls

Defense in depth: Employ multiple overlapping security controls, such as multi-factor authentication and firewalls, to create several barriers against threats.
Separation of duties: Divide critical responsibilities among multiple individuals to prevent fraud and misuse of system privileges.

### System Usability and Remediation

Keep security simple: Avoid overly complex security solutions that are difficult to manage or hinder everyday collaboration.
Fix security issues correctly: Identify the root cause of an incident, resolve the core vulnerability, and test to confirm the fix is effective.

## Software

### Open-Source vs. Proprietary Tools

| Dimension | Open-Source Tools | Proprietary Tools |
| :--- | :--- | :--- |
| **Ownership & Cost** | Publicly developed and maintained; typically free to use, subject to license terms. | Owned by an individual or vendor; typically requires licensing fees (sometimes including fees for training or updates). |
| **Source Code & Docs** | Source code and accompanying training materials are publicly accessible, allowing inspection, modification, and improvement. | Source code access and modification are restricted to the owner. |
| **Customization & Extension** | High flexibility to tailor software and build derivative services from a shared codebase. | Limited feature customization via vendor-exposed options. |
| **Update Cadence** | Users can patch or modify directly; fixes can be applied immediately upon identification. | Users generally wait on vendor release cycles (and occasionally pay for updates). |
| **Security Posture** | Broad scrutiny from informed users and professionals supports rapid issue identification and remediation, though threat actors still attempt tampering. | Relies on internal vendor control and closed source; less public code inspection. |
| **Examples Cited** | Linux, Suricata | Splunk, Google SecOps (Chronicle) SIEM tools |

---

### Security Misconception

* **Myth:** Open-source software is inherently less effective or less secure than proprietary software.
* **Counterpoint in text:** Mature open-source projects have become industry standards. While threat actors attempt to manipulate open-source tools, open access to source code enables rapid discovery and remediation by knowledgeable users and security professionals, making sustained malicious exploitation harder.

---

### Security Examples Mentioned

* **Linux:** An open-source operating system (hardware-to-user interface managing hardware communication and applications) configurable via a command-line interface (CLI), with task-specific distributions/versions. (Covered further later in the certificate program.)
* **Suricata:** An open-source network analysis and threat detection tool maintained by the Open Information Security Foundation (OISF) to remain free and publicly available. It inspects network traffic across users, hosts, and IP addresses to detect suspicious activity, generate network logs, surface threats/risks/vulnerabilities, and integrate with SIEM and other security tools across public and private sectors. (Covered further later in the program.)

## Playbooks

Security playbooks provide standardized, step-by-step procedures that pair with SIEM alerts so teams respond consistently and accurately. Preparation reduces risk ahead of time through playbooks, staffing, tooling, and user training, while detection and analysis spot and validate suspicious events. Containment stops active damage and protects critical assets before eradication and recovery remove malicious artifacts and restore normal operations. Finally, post-incident activities capture lessons learned to improve defenses, supported by ongoing coordination for reporting and compliance.

| Stage | Core Objective | Key Focus |
| --- | --- | --- |
| **Preparation** | Prevent & get ready | Playbooks, staffing, tooling, user training |
| **Detection & Analysis** | Spot & validate | Alert triage, scoping, root-cause investigation |
| **Containment** | Stop the bleeding | Isolating threats, protecting critical assets |
| **Eradication & Recovery** | Clean & restore | Removing malicious artifacts, returning to normal ops |
| **Post-Incident & Coordination** | Improve & comply | Lessons learned, control updates, reporting/compliance |

## Diversity

Privacy engineers embed data protection, transparency, and user advocacy into emerging technologies years before launch to build lasting trust. Because interpersonal skills and genuine empathy cannot simply be taught, diverse life experiences are essential to designing equitable products for everyday people. Non-technical backgrounds such as journalism or entertainment bring valuable perspectives that strengthen risk evaluation and product decision-making. Ultimately, welcoming voices from all walks of life into STEM is vital to creating better, more responsible technology. That said, these perspectives complement rather than replace the rigorous technical expertise required to build and validate secure systems.

## Playbooks and SOAR Tools

* **SOAR (Security Orchestration, Automation, and Response):** Software that integrates with threat-monitoring tools (like SIEM or MDR) to automate repetitive, low-level incident response tasks.
* **Core distinction from SIEM:** SIEM collects, correlates, and alerts on threats; SOAR executes automated actions on those alerts (orchestration + automation) to reduce manual toil.
* **Role of playbooks:** Standard operating procedures (automated workflows or human checklists) that define the exact sequence of containment, investigation, and resolution steps.
* **Canonical example:** Repeated failed logins → SIEM generates an alert → SOAR automatically locks the account to contain a potential intrusion → analyst follows the playbook to verify and remediate.