# Security Risk Foundations

## Core Definitions & CIA Alignment
In everyday speech these terms overlap, but incident response and risk planning require strict boundaries. Risk assessments evaluate exposure across the **CIA triad**: **Confidentiality** (preventing unauthorized disclosure), **Integrity** (preserving accuracy and authorized modification), and **Availability** (maintaining timely access).

| Concept | Definition | Examples |
| :--- | :--- | :--- |
| **Asset** | Any tangible or intangible resource of value to the organization. | Personnel, facilities, hardware, software, data |
| **Threat** | Any circumstance, actor, or event that can negatively impact assets. | Threat actors, outages, environmental events |
| **Vulnerability** | An internal weakness or gap that can be exploited by a threat. | Unpatched software, misconfigurations, weak locks, lost badges |
| **Risk** | The likelihood and potential impact of a threat exploiting a vulnerability to degrade CIA. | Data exfiltration, ransomware downtime, unauthorized facility entry |

## Risk Model & Calculation
Organizations set risk thresholds around their most critical assets, commonly modeling risk as:

$$\text{Risk} = \text{Likelihood} \times \text{Impact}$$

* **Uses:** Prevent disruptive incidents, identify process/system improvements, define risk tolerance, and rank high-value targets.
* **Practitioner lever:** Because impact is largely driven by asset value and business context, security work usually focuses on reducing **likelihood**—for example, taking a cleaner route lowers the odds of a nail puncturing a tire, reducing commute risk without changing the car.

## Risk Factors & Taxonomies
Exposure rises when a threat aligns with a matching vulnerability:

* **Threats**
  * **Intentional:** Deliberate or adversarial actions (e.g., exploiting a misconfigured application).
  * **Unintentional:** Non-malicious events or human error (e.g., environmental damage, tailgating/holding a secure door open).
* **Vulnerabilities**
  * **Technical:** Flaws in code, architecture, firmware, or configuration (e.g., exposed services, misconfigured software).
  * **Human:** Process, behavioral, or operational weaknesses (e.g., misplaced access cards, susceptibility to social engineering).

## Asset Management & Classification
You can only protect what you know you have. Asset management tracks inventory and associated risks across four broad classes: **digital** (customer/financial records), **information systems** (networks, software), **physical** (facilities, equipment, supplies), and **intangible** (IP, brand reputation).

### Classification Baseline
Labeling assets by sensitivity and business value supports risk prioritization, regulatory compliance, and cost control. Labeling requires four baseline facts: **inventory**, **location**, **ownership**, and **importance**.

| Tier | Typical Scope | Disclosure Impact |
| :--- | :--- | :--- |
| **Restricted** | Need-to-know / highest-sensitivity records | Severe harm; tightest access controls |
| **Confidential** | Sensitive business or regulated data | Significant negative impact |
| **Internal-only** | Employees and authorized partners | Limited to internal/partner audiences |
| **Public** | Approved external material | Negligible/no adverse impact |

*Note:* Top-tier labels vary by sector—for example, government frameworks often treat *Confidential* differently than corporate *Restricted* tiers.

### Classification Pitfalls
* **Ambiguous ownership:** Dual-use assets (such as a company laptop holding personal files) blur accountability.
* **Mixed-sensitivity artifacts:** A single record can combine public and sensitive fields (e.g., a mailing containing both a name and a private address), requiring field-level handling or segregation.

## Resource Allocation
Continuous, exhaustive monitoring across every system and facility is rarely feasible. Risk planning—paired with accurate asset inventories and classifications—directs budget, telemetry, and remediation to the highest-consequence threat-vulnerability pairings.