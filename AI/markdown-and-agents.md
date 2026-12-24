Markdown-driven agentic pipelines (`spec.md` → `plan.md` → `tasks.md`, `AGENTS.md`, skills files) are a **genuinely useful staging layer**, not a replacement for code. The catch is *where* the AI sits in that loop: using AI to **draft** a spec for you to review before code exists is a real win; using AI to **generate markdown that feeds AI to generate code** with no hard verification gate is just a slower, more expensive way to launder hallucinations.

## Where it actually earns its keep

* **Reviewable intent before diff sprawl:** Having an agent propose a markdown plan or PR spec forces product/architecture assumptions into the open before you’re reading 800 lines of generated code.
* **Portable repo memory:** Plain Markdown sits cleanly in Git, diffs well, and survives tool switching (unlike proprietary chat histories).
* **Multi-agent handoffs & scoping:** Narrowed briefs, checklists, and explicit "do not touch" boundaries keep sub-agents from wandering—provided the files stay short and high-signal.

## Where it turns into theater

* **Recursive prose drift (the core risk of AI-makes-Markdown-for-AI):** An LLM summarizing a codebase or another LLM’s prompt tends to invent *plausible* invariants, stale APIs, or fake guarantees. If the next agent treats that `.md` as ground truth, you get confident, well-formatted nonsense.
* **Weak empirical lift from "context bloat":** Research on agent context files (e.g., ETH Zurich / LogicStar.ai’s 2026 evaluation of `AGENTS.md`) found no slam-dunk accuracy gains across the board—walls of prose often add tokens without fixing actual reasoning gaps.
* **Dual-source rot:** Two sources of truth (code vs. Markdown specs) rot fast unless CI or tests enforce the contract.

## How to keep it honest

1. **Treat Markdown as a proposal, not a compiler:** Human-edit the spec/plan *before* the implementation pass; never let an unreviewed AI-written spec auto-trigger a big refactor.
2. **Put teeth outside the Markdown:** Commands, schemas, type systems, property/unit tests, and integration suites are the real authority—Markdown should point to them, not imitate them.
3. **Keep invariants atomic and falsifiable:** "Follow clean architecture" is wasted tokens; exact constraints, edge cases, and failure modes are useful.
4. **Match ceremony to blast radius:** For small features or tight loops, direct code + tests beats a multi-file Markdown pipeline.

[Spec-driven development for coding agents](https://www.youtube.com/watch?v=fIU3hu16UXY) breaks down the triage-and-spec PR gate pattern that makes Markdown-first loops less prone to silent assumption drift.

> https://x.com/trq212/status/2052809885763747935 / https://claude.dev/blog/using-claude-code-the-unreasonable-effectiveness-of-html/