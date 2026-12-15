# Learning Hub

Central repository for structured study notes, practical exercises, and certification prep.

---

## Active Tracks

| Track | Focus | Status |
| :--- | :--- | :--- |
| **[ProjectManagement](./ProjectManagement/)** | Google PM Certificate, PMI CAPM, CompTIA Project+ | In Progress |
| **[SecurityAnalysis](./SecurityAnalysis/)** | Google Cybersecurity Certificate, threat/risk analysis | In Progress |
| **[AI](./AI/)** | Agentic workflows, ComfyUI | Active |
| **[Business](./Business/)** | Game development & Steam retention/monetization | Active |
| **[Vlogging](./Vlogging/)** | Fedora AV pipeline, post-production stack, channel ops | Active |
| **[DataAnalysis](./DataAnalysis/)** | Analytical workflows, data tooling, reporting | Planned |
| **[JobSearch](./JobSearch/)** | Positioning, target roles, interview prep | Active |

---

## Project Management Roadmap

Directory layout under `ProjectManagement/knowledge/`:

| Module | Course Notes | Exercises & Artifacts | Learning Focus |
| :--- | :--- | :--- | :--- |
| **01. Foundations** | [courses/01-Foundations](./ProjectManagement/knowledge/courses/01-Foundations/) | [exercises/01-Foundations](./ProjectManagement/knowledge/exercises/01-Foundations/) | PM roles, methodologies (Waterfall/Agile), org structures |
| **02. Initiation** | [courses/02-Initiation](./ProjectManagement/knowledge/courses/02-Initiation/) | [exercises/02-Initiation](./ProjectManagement/knowledge/exercises/02-Initiation/) | Project charter, scope, stakeholders, RACI, OKRs |
| **03. Planning** | [courses/03-Planning](./ProjectManagement/knowledge/courses/03-Planning/) | [exercises/03-Planning](./ProjectManagement/knowledge/exercises/03-Planning/) | WBS, critical path, budgeting, risk register, comms plan |
| **04. Running** | [courses/04-Running](./ProjectManagement/knowledge/courses/04-Running/) | [exercises/04-Running](./ProjectManagement/knowledge/exercises/04-Running/) | Execution, tracking KPIs, quality management, change control |
| **05. Agile** | [courses/05-Agile](./ProjectManagement/knowledge/courses/05-Agile/) | [exercises/05-Agile](./ProjectManagement/knowledge/exercises/05-Agile/) | Scrum ceremonies, backlogs, velocity, Kanban |
| **06. Applying** | [courses/06-Applying](./ProjectManagement/knowledge/courses/06-Applying/) | [exercises/06-Applying](./ProjectManagement/knowledge/exercises/06-Applying/) | Capstone scenarios, end-to-end artifacts, exam synthesis |

---

## Security Analysis Roadmap

Directory layout under `SecurityAnalysis/` (see [index.md](./SecurityAnalysis/index.md)):

| Module | Course Notes | Exercises & Artifacts | Learning Focus |
| :--- | :--- | :--- | :--- |
| **01. Foundations of Cybersecurity** | [courses/01-foundations-of-cybersecurity](./SecurityAnalysis/courses/01-foundations-of-cybersecurity/) | [exercises/01-foundations-of-cybersecurity](./SecurityAnalysis/exercises/01-foundations-of-cybersecurity/) | Security principles, the CIA triad, threat actors, security architecture, industry frameworks, compliance, privacy and ethics. |
| **02. Manage Security Risks** | [courses/02-play-it-safe-manage-security-risks](./SecurityAnalysis/courses/02-play-it-safe-manage-security-risks/) | [exercises/02-play-it-safe-manage-security-risks](./SecurityAnalysis/exercises/02-play-it-safe-manage-security-risks/) | Risk identification and assessment, threat modelling, risk treatment, security controls, governance and risk management frameworks. |
| **03. Networks & Network Security** | [courses/03-connect-and-protect-networks-and-network-security](./SecurityAnalysis/courses/03-connect-and-protect-networks-and-network-security/) | [exercises/03-connect-and-protect-networks-and-network-security](./SecurityAnalysis/exercises/03-connect-and-protect-networks-and-network-security/) | Network architecture, protocols, infrastructure, network traffic, common attack vectors, network threats and defensive security measures. |
| **04. Linux & SQL** | [courses/04-tools-of-the-trade-linux-and-sql](./SecurityAnalysis/courses/04-tools-of-the-trade-linux-and-sql/) | [exercises/04-tools-of-the-trade-linux-and-sql](./SecurityAnalysis/exercises/04-tools-of-the-trade-linux-and-sql/) | Linux command-line operations, filesystem navigation, permissions, shell utilities, SQL queries and structured data investigation. |
| **05. Assets, Threats & Vulnerabilities** | [courses/05-assets-threats-and-vulnerabilities](./SecurityAnalysis/courses/05-assets-threats-and-vulnerabilities/) | [exercises/05-assets-threats-and-vulnerabilities](./SecurityAnalysis/exercises/05-assets-threats-and-vulnerabilities/) | Asset identification and classification, threat analysis, vulnerability assessment, attack surfaces, exposure management and remediation. |
| **06. Detection & Response** | [courses/06-sound-the-alarm-detection-and-response](./SecurityAnalysis/courses/06-sound-the-alarm-detection-and-response/) | [exercises/06-sound-the-alarm-detection-and-response](./SecurityAnalysis/exercises/06-sound-the-alarm-detection-and-response/) | Security monitoring, log analysis, intrusion detection, incident investigation, incident response procedures and escalation. |
| **07. Automate Tasks with Python** | [courses/07-automate-cybersecurity-tasks-with-python](./SecurityAnalysis/courses/07-automate-cybersecurity-tasks-with-python/) | [exercises/07-automate-cybersecurity-tasks-with-python](./SecurityAnalysis/exercises/07-automate-cybersecurity-tasks-with-python/) | Python fundamentals, scripting, data processing, regular expressions, file handling and automation of routine security tasks. |
| **08. Prepare for Cybersecurity Jobs** | [courses/08-put-it-to-work-prepare-for-cybersecurity-jobs](./SecurityAnalysis/courses/08-put-it-to-work-prepare-for-cybersecurity-jobs/) | [exercises/08-put-it-to-work-prepare-for-cybersecurity-jobs](./SecurityAnalysis/exercises/08-put-it-to-work-prepare-for-cybersecurity-jobs/) | Security analyst responsibilities, professional practices, communication, portfolio development, interview preparation and career readiness. |

---

## Other Tracks

* **[AI](./AI/):** [Agentic](./AI/Agentic/) · [Comfy/notes.md](./AI/Comfy/notes.md)
* **[Business](./Business/):** [GD/Steam/retention-monetization.md](./Business/GD/Steam/retention-monetization.md)
* **[Vlogging](./Vlogging/):** [index.md](./Vlogging/index.md) — mirrored [courses/](./Vlogging/courses/) and [exercises/](./Vlogging/exercises/) (`01-fedora-av-pipeline.md`, `02-post-production-stack.md`, `03-channel-ops-and-assets.md`)

---

## Conventions

- **Naming:**
  - Use descriptive, topic-based filenames (`attack-types.md`).
  - Use numbered prefixes only when ordering is meaningful (`glossary-part-1.md`).
  - Use stable names for recurring documents (`notes.md`, `log.md`).
  - Use date prefixes (`YY-MM-DD-topic-slug.md`) for chronological entries.
- **Courses vs. Exercises:** `courses/` holds distilled theory and exam concepts; `exercises/` holds concrete deliverables (charters, logs, schedules).
- **Search:** Use `git grep "<term>"` from the repo root for instant cross-track lookup.

---

## Reuse & Adaptation

The structure, templates, and study notes in this repository are shared openly. Feel free to fork, adapt, or reuse this layout for your own certification prep and personal knowledge management.

### Later objectives

> * [PMI — Certified Associate in Project Management (CAPM)](https://www.pmi.org/certifications/certified-associate-capm)
> * [CompTIA — Project+ Certification](https://www.comptia.org/certifications/project)
>

> [!IMPORTANT]
> ### Command & Credentials
>
> **Active Course Portals (Google Career Certificates France)**
> * [My Learning Dashboard (In Progress)](https://www.coursera.org/organizations/ekstend/my-learning?myLearningTab=IN_PROGRESS)
> * [Google Project Management](https://www.coursera.org/specializations/google-project-management) — [Course 1: Foundations](https://www.coursera.org/learn/project-management-foundations/home/welcome) · [Course 2: Initiation](https://www.coursera.org/learn/project-initiation-google/home/welcome) · [Course 3: Planning](https://www.coursera.org/learn/project-planning-google/home/welcome) · [Course 4: Execution](https://www.coursera.org/learn/project-execution-google/home/welcome) · [Course 5: Agile](https://www.coursera.org/learn/agile-project-management/home/welcome) · [Course 6: Capstone](https://www.coursera.org/learn/applying-project-management/home/welcome) · [Course 7: Job Search with AI](https://www.coursera.org/learn/accelerate-your-job-search-with-ai/home/welcome)
> * [Google Cybersecurity](https://www.coursera.org/specializations/google-cybersecurity) — [Course 1: Foundations](https://www.coursera.org/learn/foundations-of-cybersecurity/home/welcome) · [Course 2: Manage Security Risks](https://www.coursera.org/learn/manage-security-risks/home/welcome) · [Course 3: Networks & Network Security](https://www.coursera.org/learn/networks-and-network-security/home/welcome) · [Course 4: Linux & SQL](https://www.coursera.org/learn/linux-and-sql/home/welcome) · [Course 5: Assets, Threats & Vulnerabilities](https://www.coursera.org/learn/assets-threats-and-vulnerabilities/home/welcome) · [Course 6: Detection & Response](https://www.coursera.org/learn/detection-and-response/home/welcome) · [Course 7: Automate Tasks with Python](https://www.coursera.org/learn/automate-cybersecurity-tasks-with-python/home/welcome) · [Course 8: Prepare for Cybersecurity Jobs](https://www.coursera.org/learn/prepare-for-cybersecurity-jobs/home/welcome) · [Course 9: Job Search with AI](https://www.coursera.org/learn/accelerate-your-job-search-with-ai/home/welcome)
> * [Google Data Analytics](https://www.coursera.org/specializations/google-data-analytics) — [Course 1: Foundations](https://www.coursera.org/learn/foundations-data/home/welcome) · [Course 2: Ask Questions](https://www.coursera.org/learn/ask-questions-make-decisions/home/welcome) · [Course 3: Prepare Data](https://www.coursera.org/learn/data-preparation/home/welcome) · [Course 4: Process Data](https://www.coursera.org/learn/process-data/home/welcome) · [Course 5: Analyze Data](https://www.coursera.org/learn/analyze-data/home/welcome) · [Course 6: Share Data](https://www.coursera.org/learn/visualize-data/home/welcome) · [Course 7: Data Analysis with Python](https://www.coursera.org/learn/introduction-to-data-analysis-using-python/home/welcome) · [Course 8: Capstone](https://www.coursera.org/learn/google-data-analytics-capstone/home/welcome) · [Course 9: Job Search with AI](https://www.coursera.org/learn/accelerate-your-job-search-with-ai/home/welcome)
>
> **Achievements & Certificates**
> * [Google AI Professional Certificate](https://www.coursera.org/account/accomplishments/specialization/HQCBLAU9I11I) — *Issued Nov 2026 (`HQCBLAU9I11I`)*
> * [Accelerate Your Job Search with AI](https://www.coursera.org/account/accomplishments/verify/XACQSC6IVTS3) — *Issued Dec 2026 (`XACQSC6IVTS3`)*