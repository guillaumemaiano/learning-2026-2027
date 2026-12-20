# Operating System Security Reference

## 1. Common Operating Systems and Licensing

### 1.1 Desktop Operating Systems
* **Windows:** Proprietary, commercially licensed OS developed by Microsoft.
* **macOS:** Proprietary OS built on Darwin (including open-source components such as the XNU kernel and associated utilities); the Aqua UI and most higher-level frameworks are proprietary.
* **Linux:** Open-source kernel used across many distributions, which may still bundle proprietary firmware, drivers, and user-space components.

### 1.2 Linux Distributions Relevant to Security
* **Kali Linux (OffSec):** Debian-based open-source distro pre-loaded with penetration-testing (simulated attacks to find flaws) and digital-forensics (post-incident data collection/analysis) toolsets.
* **Ubuntu:** Debian-derived, GUI/CLI-capable distro widely used across security, general IT, and cloud servers; strong package-manager ecosystem and community support.
* **Parrot:** Debian-based open-source security distro pairing pre-installed pentest/forensics tools with a user-friendly GUI and CLI.
* **Red Hat Enterprise Linux (RHEL):** Paid, subscription-backed enterprise distro featuring dedicated vendor support.
* **AlmaLinux:** Community-driven, RHEL-compatible drop-in replacement after CentOS 8 ended in December 2021 (preserving CentOS-era apps and configs).

### 1.3 Education and Mobile Operating Systems
* **ChromeOS:** Built on ChromiumOS, layered with proprietary Google components, services, and device-management features.
* **Android:** Built on the Android Open Source Project (AOSP); most consumer devices also depend on proprietary Google Mobile Services (GMS), vendor apps, and binary firmware blobs.
* **iOS:** Apple's proprietary mobile OS, sharing Darwin-derived foundations with macOS.

---

## 2. Boot Chain and Execution Flow

### 2.1 Early Startup and Boot Sequence
Initializes hardware, establishes the execution environment, and loads the OS:

`Power-on` → `Firmware (BIOS/UEFI, incl. POST)` → `Boot Manager / Bootloader` → `OS Kernel` → `System Initialization`

* **BIOS:** Legacy firmware interface for hardware initialization and boot handoff.
* **UEFI:** Modern replacement (predominant since the late 2000s) adding Secure Boot and standardized boot management.
* **POST (Power-On Self-Test):** Hardware diagnostics and initialization executed as part of firmware startup.
* **Bootloader:** Loads the OS kernel and initialization components.
* **OS Kernel:** Core layer managing hardware resources, processes, memory, and system operations.

### 2.2 Boot Security Considerations
Endpoint security software usually runs inside the OS, so pre-boot stages need hardware-backed controls:
* **Secure Boot:** Validates digital signatures of boot components against trusted firmware databases before execution.
* **Measured Boot:** Records cryptographic measurements of executed boot components in TPM Platform Configuration Registers (PCRs).
* **TPM (Trusted Platform Module):** Hardware or firmware security module providing cryptographic primitives, protected storage, and attestation.

These mechanisms complement one another rather than substitute for each other: Secure Boot gates execution, Measured Boot logs what ran, and TPM attestation supports integrity verification—none guarantees freedom from flaws or malicious logic.

### 2.3 Runtime Interaction Model
`User` → `Application` → `Operating System` → `Hardware` → `Operating System` → `Application` → `User`

* **User:** Initiates actions and supplies input.
* **Application:** Captures intent, runs app logic, and displays output.
* **Operating System:** Abstracts hardware, enforces access controls, and schedules resources.
* **Hardware:** Executes instructions and performs compute, storage, and network I/O.

Mapping incidents to this boundary clarifies root cause across user-space apps, privilege/access checks, kernel/drivers, firmware, or hardware side channels.

---

## 3. Virtualization and Virtual Machines

### 3.1 Core Concepts
A **Virtual Machine (VM)** is a software-defined environment emulating CPU, memory, storage, and network interfaces, running its own OS independently of the host. Resource allocation (static partitions, dynamic allocation, ballooning, or overcommitment) depends on hypervisor policy—for example, splitting 16 GB of RAM into 4 GB for the host and 4 GB for each of three guests.

### 3.2 Other Forms of Virtualization
* **Server virtualization:** Multiple virtual servers on one physical host.
* **Network virtualization:** Logical networks abstracted from physical switching/routing hardware.
* **Storage virtualization:** Logical storage pools backed by physical media.
* **Application virtualization:** Isolated or abstracted app execution without necessarily requiring a full guest OS.

### 3.3 Security Considerations
* **Sandboxing & triage:** Useful for investigating compromised hosts, analyzing samples, detonating malware, testing configs, and reproducing bugs.
* **Isolation limits:** Not a trust boundary. **VM escapes** abuse hypervisor or device-model flaws to reach the host. Watch additional attack surfaces: shared folders/filesystems, clipboard sharing, USB/device passthrough, virtual NICs, management planes, and outbound C2 from inside the guest.

### 3.4 Efficiency and Resource Management
Consolidates workloads onto fewer physical machines, lowering hardware overhead and simplifying testing, deployment, recovery, and OS separation.

### 3.5 Hypervisors
Creates, schedules, isolates, and manages VM lifecycles. **KVM** (Kernel-based Virtual Machine) is an open-source, hardware-assisted hypervisor built into the Linux kernel, commonly paired with **QEMU** (device emulation) and **libvirt** (management APIs/tooling).

---

## 4. Vulnerability Management and Threat Intelligence

### 4.1 Information Sources and Verification

| Source Type | Primary Role | Verification Standard |
|---|---|---|
| Vendor & distro advisories | Patch applicability, affected products, remediation | Official vendor portals & signed/authenticated repos |
| Vulnerability indexes | IDs, descriptions, severity metadata | CVE records, CNA disclosures, NVD enrichment |
| Exploitation intelligence | Active in-the-wild exploitation | CISA KEV & authoritative CERT/gov advisories |
| Exploitation probability | 30-day exploitation likelihood | FIRST EPSS data |
| Hardware & firmware advisories | Microcode, BIOS/UEFI, BMC fixes | Signed manufacturer advisories & firmware releases |
| Community & research channels | Early signals, analysis, emerging campaigns | Corroborate against primary advisories/records |

### 4.2 Identification and Prioritization
* **CVE:** Standardized identifiers for publicly disclosed vulnerabilities.
* **NVD (NIST):** Enriches CVEs with CVSS scores, CPE mappings, references, and metadata (often with publication/enrichment lag).
* **CVSS:** Technical severity scoring (attack vector/complexity, privileges, user interaction, CIA impact)—not full operational risk.
* **CISA KEV:** Catalog of vulnerabilities with observed in-the-wild exploitation.
* **EPSS (FIRST):** Probabilistic 30-day exploitation estimate.
* **OSV:** Ecosystem-mapped advisories for open-source packages and dependency trees.

### 4.3 Contextual Risk Assessment
Pair CVSS, KEV, and EPSS with exposure/reachability, exploit availability, confirmed activity, asset criticality, business impact, compensating controls, and patch feasibility. A lower-severity flaw actively exploited on an exposed critical host can outrank a higher-CVSS issue.

### 4.4 Vendor and OS Advisories
* **OS & platform:** MSRC, Apple Security Updates, Ubuntu CVE Tracker, Red Hat Security Data/Errata, Debian Security Advisories, SUSE Security Advisories, Deepin Security Updates (release-dependent cadence), FreeBSD Security Advisories, OpenBSD Security, Android Security Bulletins, ChromeOS Release & Security Notes.
* **Cloud scope:** Google Cloud Security Bulletins cover cloud products/services separately from end-user OS bulletins.

### 4.5 Independent Research and Community Intelligence
* **Research & lists:** Zero Day Initiative (ZDI), Google Project Zero, `oss-security`, Full Disclosure.
* **Community / Telegram / Blue Team channels:** Useful for early awareness and shared IOCs, but unauthoritative—expect noise, duplicates, incomplete version scope, unverified claims, and spoofing risks. Always corroborate before acting.

---

## 5. Residual Security Exposure in Up-to-Date Systems

### 5.1 Update and Remediation Delays
`Disclosure` → `Advisory` → `Patch` → `Package` → `Deployment` → `Verification`

Exposure persists across backporting lags, repo delays, maintenance windows, and pending reboots.

### 5.2 Out-of-Band Components
Base OS updates do not automatically cover browsers/engines, hypervisors, containers, drivers, BIOS/UEFI, CPU microcode, BMCs, or third-party dependencies.

### 5.3 Unknown Vulnerabilities and Supply-Chain Compromises
Advisories cannot cover zero-days, undisclosed flaws, compromised builds/repos/updaters, or undetected intrusions. Mitigate with segmentation, egress filtering, least privilege, EDR, centralized logging, integrity checks, and application control.

---

## 6. Legacy Systems and Compensating Controls

### 6.1 Legacy Operating Systems
End-of-life (EoL) systems persist due to compatibility, proprietary apps, hardware limits, continuity, migration costs, or compliance. Without regular vendor support, known flaws remain open; special/community patches do not replace migration.

### 6.2 Compensating Security Controls
* **Network isolation:** Restricted VLANs, strict ingress/egress filtering, segmentation/microsegmentation, service allowlisting, air-gapping where warranted.
* **Virtualization & containment:** Hardened VMs with tight integration/device/network limits. Containers share the host kernel and do **not** provide VM-grade isolation.
* **Hardening & monitoring:** Strip unneeded services/accounts, enforce least privilege, deploy supported host IDS/EDR and read-only images where feasible, centralize logs, and test backups.
* **Governance:** Document business justification, inventory/dependencies, risk acceptance, owners, exception/retirement dates, and periodic reviews.
