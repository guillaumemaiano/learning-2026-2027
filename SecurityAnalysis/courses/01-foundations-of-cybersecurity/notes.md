# Cybersecurity Fundamentals: Threats, Frameworks and Compliance

> **Note: This course is very US-centric and almost completely ignores European models.**

The material covers:

- NIST CSF and RMF.
- FedRAMP.
- FERC-NERC / CIP.
- HIPAA.
- U.S. federal regulatory structures.
- GDPR, essentially as the sole substantial European reference.

> Yet it barely acknowledges the European cybersecurity ecosystem.

**Important omissions include:**

| European framework / regulation | Relevance |
|---|---|
| ISO/IEC 27001 | Internationally recognised ISMS standard, widely used in Europe. |
| ISO/IEC 27002 | Security controls and implementation guidance. |
| NIS2 Directive | Cybersecurity obligations for essential and important entities. |
| DORA | Digital operational resilience in the financial sector. |
| ENISA | European Union Agency for Cybersecurity. |
| EU Cybersecurity Certification Scheme (ECCS) | European cybersecurity certification framework. |
| Cyber Resilience Act (CRA) | Cybersecurity requirements for products with digital elements. |
| eIDAS 2.0 | European digital identity and trust services framework. |

## 1. Understanding Past Cyberattacks

Understanding past cyberattacks provides crucial context for modern security analysts, as many present-day threats are adaptations of earlier malware.

### 1.1 Malware Fundamentals

A computer virus attaches to programs or documents, spreading across networks to cause damage. It is part of the broader category called **malware**.

Early developers often underestimated how quickly their code would propagate and the scale of disruption it would create.

### 1.2 Historical Cyberattacks

#### The Brain Virus (1986)

- Created to track pirated medical software, it spread via infected floppy disks across systems worldwide within months.
- It significantly slowed computer performance and disrupted business operations, demonstrating the need for formal security and continuity planning.

#### The Morris Worm (1988)

- Designed to gauge the size of the internet, it repeatedly re-infected systems until memory was exhausted, crashing roughly 10% of connected computers.
- The incident caused millions of dollars in damages and led directly to the establishment of Computer Emergency Response Teams (CERTs) to manage security incidents.

---

## 2. Understanding Security Frameworks

Security frameworks provide guidelines for implementing a structured security lifecycle and meeting regulatory compliance.

They are designed to:

- Protect sensitive data, such as Personally Identifiable Information (PII) and financial records.
- Address security weaknesses.
- Align security practices with business goals.

### 2.1 Four Core Components of Frameworks

1. **Identifying and documenting security goals:** Establishing security objectives, such as compliance with privacy regulations like GDPR.
2. **Setting guidelines to achieve security goals:** Defining the guidelines and requirements necessary to meet established objectives.
3. **Implementing strong security processes:** Designing and carrying out concrete procedures, such as workflows to update or delete user profile information.
4. **Monitoring and communicating results:** Tracking system activity and reporting security issues or compliance status to managers and officers.

### 2.2 Role of Security Controls

Security controls are specific safeguards and countermeasures designed to reduce or manage identified security risks.

They represent practical measures applied by security analysts. For example, tracking mandatory employee privacy training can help prevent data breaches.

---

## 3. Secure Design

### 3.1 The CIA Triad

The **CIA Triad** focuses on three fundamental principles:

- **Confidentiality:** Ensuring authorized access to information.
- **Integrity:** Ensuring data reliability and protecting it from tampering.
- **Availability:** Ensuring data remains accessible to authorized users.

An **asset** is any item with value to an organization. Higher-risk assets containing sensitive data require stricter security controls.

### 3.2 The NIST Cybersecurity Framework (CSF)

Developed by the National Institute of Standards and Technology (NIST), the NIST CSF is a voluntary set of standards, guidelines, and best practices.

Security professionals rely on this framework as a foundational baseline to identify, manage, and mitigate both short- and long-term security risks.

### 3.3 Threat Actors and Risk Mitigation

- **Disgruntled employees:** Employees can represent significant threats due to their existing access to sensitive data. Organizations should therefore strictly restrict access to what is needed for job duties.
- **Workforce diversity:** Employing a diverse workforce provides varied perspectives that enhance an organization's ability to identify motives and mitigate malicious activity.

---

## 4. Frameworks, Regulations and Compliance

Security frameworks are guidelines used for building plans to help mitigate risks and threats to data and privacy.

They have four core components:

1. Identifying and documenting security goals.
2. Setting guidelines to achieve security goals.
3. Implementing strong security processes.
4. Monitoring and communicating results.

**Compliance** is the process of adhering to internal standards and external regulations.

### 4.1 Examples of Frameworks and Regulations

The National Institute of Standards and Technology (NIST) is a U.S.-based agency that develops multiple voluntary compliance frameworks that organizations worldwide can use to help manage risk.

The more aligned an organization is with compliance, the lower the risk.

Examples of frameworks include:

- **NIST Cybersecurity Framework (CSF)**
- **NIST Risk Management Framework (RMF)**

References:
- https://www.nist.gov/cyberframework
- https://csrc.nist.gov/projects/risk-management/about-rmf

#### Federal Energy Regulatory Commission – North American Electric Reliability Corporation (FERC-NERC)

FERC-NERC is a regulation that applies to organizations that work with electricity or that are involved with the U.S. and North American power grid.

These types of organizations have an obligation to:

- Prepare for potential security incidents.
- Mitigate potential security incidents.
- Report any potential security incident that can negatively affect the power grid.

They are also legally required to adhere to the Critical Infrastructure Protection (CIP) Reliability Standards defined by the FERC.

#### Federal Risk and Authorization Management Program (FedRAMP®)

FedRAMP is a U.S. federal government program that standardizes security assessment, authorization, monitoring, and handling of cloud services and product offerings.

Its purpose is to provide consistency across the government sector and third-party cloud providers.

#### Center for Internet Security (CIS®)

CIS is a nonprofit with multiple areas of emphasis.

It provides a set of controls that can be used to safeguard systems and networks against attacks. Its purpose is to help organizations establish a better plan of defense.

CIS also provides actionable controls that security professionals may follow if a security incident occurs.

#### General Data Protection Regulation (GDPR)

GDPR is a European Union (E.U.) general data regulation that protects the processing of E.U. residents' data and their right to privacy in and out of E.U. territory.

For example, if an organization is not being transparent about the data they are holding about an E.U. citizen and why they are holding that data, this is an infringement that can result in a fine to the organization.

Additionally, if a breach occurs and an E.U. citizen's data is compromised, they must be informed. The affected organization has 72 hours to notify the E.U. citizen about the breach.

#### Payment Card Industry Data Security Standard (PCI DSS)

PCI DSS is an international security standard meant to ensure that organizations storing, accepting, processing, and transmitting credit card information do so in a secure environment.

The objective of this compliance standard is to reduce credit card fraud.

#### Health Insurance Portability and Accountability Act (HIPAA)

HIPAA is a U.S. federal law established in 1996 to protect patients' health information.

This law prohibits patient information from being shared without their consent.

It is governed by three rules:

1. Privacy.
2. Security.
3. Breach notification.

Organizations that store patient data have a legal obligation to inform patients of a breach because if patients' Protected Health Information (PHI) is exposed, it can lead to identity theft and insurance fraud.

**Protected Health Information (PHI)** relates to the past, present, or future physical or mental health or condition of an individual, whether it's a plan of care or payments for care.

Along with understanding HIPAA as a law, security professionals also need to be familiar with the **Health Information Trust Alliance (HITRUST®)**, which is a security framework and assurance program that helps institutions meet HIPAA compliance.

#### International Organization for Standardization (ISO)

ISO was created to establish international standards related to technology, manufacturing, and management across borders.

It helps organizations improve their processes and procedures for staff retention, planning, waste, and services.

#### System and Organization Controls (SOC 1, SOC 2)

The American Institute of Certified Public Accountants® (AICPA) Auditing Standards Board developed this standard.

SOC 1 and SOC 2 are a series of reports that focus on an organization's user access policies at different organizational levels, such as:

- Associate
- Supervisor
- Manager
- Executive
- Vendor
- Others

They are used to assess an organization's financial compliance and levels of risk.

They also cover confidentiality, privacy, integrity, availability, security, and overall data safety. Control failures in these areas can lead to fraud.

### 4.2 Further Research

**Pro tip:** There are a number of regulations that are frequently revised. You are encouraged to keep up-to-date with changes and explore more frameworks, controls, and compliance.

Two suggestions to research:

- Gramm-Leach-Bliley Act.
- Sarbanes-Oxley Act.

---

## 5. PII: Handling and Storing Personal Information

### 5.1 Handling and Storing PII

Organizations must be deliberate about how PII is handled and maintain continuous awareness of where it is stored.

Protecting PII is often necessary to comply with specific laws and regulations depending on your role and industry.

### 5.2 Consequences of Non-Compliance

- Failing to meet data protection obligations can trigger inquiries from government regulators and customers.
- Mishandling sensitive data frequently results in legal action and lawsuits from affected victims.

### 5.3 Navigating Legal and Regulatory Requirements

Data privacy laws are complex and vary widely across countries, states, and local jurisdictions.

While government websites provide compliance guidelines, organizations should seek professional legal counsel for specific jurisdictional questions.