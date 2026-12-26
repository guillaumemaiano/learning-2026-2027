# Mission Brief — Russian Cyber Context

**Project:** Development of an in-depth cybersecurity learning resource  
**Target format:** Interactive HTML document built from Markdown  
**Organisation:** Collaboration between ChatGPT, Claude and Gemini

## 1. Objective

Develop a learning resource dedicated to the Russian cybersecurity context (*Russian Cyber Context*).

The document should explain Russian cyber operations within their geopolitical, strategic, military and technical environments.

The goal is not to produce a conventional linear presentation, but a modular reference resource that allows readers to explore topics progressively.

The guiding principle is **“deep dives inside deep dives”**: each subject can be explored at multiple levels of depth, without requiring readers to go through the entire document.

## 2. Division of Responsibilities

### ChatGPT — Architecture and Instructional Design

Responsibilities:

- Define learning objectives.
- Develop detailed chapter outlines.
- Identify topics requiring further investigation.
- Formulate research questions.
- Establish validation and coverage criteria.
- Review the overall consistency of the resulting content.

Deliverables:

- Course outlines.
- Topic hierarchies.
- Deep-dive plans.
- Research briefs.
- Critical content reviews.

### Gemini — In-Depth Research

Responsibilities:

- Conduct in-depth documentary research (*Deep Research*).
- Identify relevant sources.
- Gather facts, events, doctrines and analyses.
- Present competing interpretations.
- Identify uncertainties and controversies.

Deliverables:

- Research reports.
- Bibliographies and references.
- Documentary summaries.
- Timelines and case studies.
- Source-backed factual findings.

### Claude — Extraction and Presentation

Responsibilities:

- Extract relevant information from research documents.
- Organise data according to the agreed outlines.
- Produce summaries, tables and explanatory materials.
- Build Markdown and HTML documents.
- Implement navigation and expandable content.

Deliverables:

- Structured notes.
- Comparative tables.
- Markdown documents.
- HTML pages.
- Diagrams and documentary presentations.

## 3. Workflow

The process consists of five stages.

1. **Design — ChatGPT**

   Define the subject, learning objectives, outline and research questions.

2. **Research — Gemini**

   Conduct documentary research based on the established brief. Findings must include verifiable references.

3. **Extraction and Structuring — Claude**

   Organise findings according to the agreed outline. Preserve references and distinguish between facts, analyses and hypotheses.

4. **Review — ChatGPT**

   Check consistency, instructional relevance, thematic coverage and the reliability of claims.

5. **Publication — Claude**

   Integrate validated content into the final document.

This process is iterative: a review may generate new research questions, followed by further extraction or content revisions.

## 4. Document Architecture

The learning resource will follow a hierarchical structure.

- **Main course:** concise presentation of essential concepts.
- **Deep dives:** self-contained thematic explorations.
- **Nested deep dives:** technical, historical or doctrinal investigations within those explorations.
- **References:** sources, bibliographies, glossaries and supplementary resources.

Example structure:

```text
Russian Cyber Context
│
├── 01. Strategic Context
│   ├── Russian Security Doctrine
│   ├── Strategic Culture
│   │   ├── Historical Background
│   │   └── Information Confrontation
│   └── Geopolitical Objectives
│
├── 02. Russian Cyber Capabilities
│   ├── State Actors
│   ├── Intelligence Organisations
│   ├── Cybercrime Ecosystem
│   └── Technical Capabilities
│
├── 03. Operations and Case Studies
│   ├── Espionage
│   ├── Disruption
│   ├── Influence Operations
│   └── Critical Infrastructure
│
├── 04. Strategic Implications
│   ├── Hybrid Warfare
│   ├── Deterrence and Escalation
│   └── International Security
│
└── 05. Defensive Implications
    ├── Threat Modelling
    ├── Attribution
    ├── Resilience
    └── Incident Response
```

This hierarchy is an initial proposal and may evolve as research progresses.

## 5. Technical Format

**Primary source format:** Markdown.

**Publication format:** HTML.

HTML will provide features such as:

- Expandable sections using `<details>` and `<summary>`.
- Navigation between chapters and their deep dives.
- Cross-references between topics.
- Comparative tables.
- SVG diagrams.
- Document-wide search.
- Presentation adapted to different reading levels.

Readers should be able to understand the main course without exploring every deep dive.

## 6. Traceability and Quality Control

No model should be treated as an independent source of truth.

The following rules apply:

- Every significant factual claim must be traceable to a source.
- Sources must retain stable identifiers.
- Documented facts must be distinguished from interpretations.
- Hypotheses must be explicitly identified.
- Uncertainties and disagreements between sources must be preserved.
- Corrections must not silently erase documentary discrepancies.

A shared source registry should contain, wherever possible:

- Identifier.
- Title.
- Author or organisation.
- URL.
- Publication date.
- Access date.
- Related topic.
- Supported claims.

## 7. Guiding Principle

The three models have distinct and complementary responsibilities:

- **ChatGPT designs and reviews.**
- **Gemini researches.**
- **Claude extracts and presents.**

The objective is to produce a coherent, verifiable, in-depth and evolving learning resource, rather than simply combining three independent outputs.

The quality of the result will depend on the separation of responsibilities, documentary traceability and content validation at every stage.