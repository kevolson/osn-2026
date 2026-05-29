# AI in Healthcare: Balancing Governance and Innovation

**Conference:** Open Source North 2026
**Speakers:**
- Janet — Senior Director, Advanced Analytics & AI, Oscar Health (Minnesota)
- Zach Olson — Software Engineer / Technical Lead, SDG

---

## Overview

This session presented a real-world case study of building and deploying **Lumina**, a Gen AI-powered care management platform at Oscar Health (Minnesota). The talk covered the full arc: identifying a high-value problem, navigating a two-stage AI governance process, the technical architecture of the platform, hard lessons from production, and what's next. Equal weight was given to governance, change management, and engineering — a rare combination that made this one of the more grounded AI case studies at the conference.

The central problem: care managers (clinical nurses) were spending 60% of their time on documentation and manual research instead of actually engaging with members. Lumina used LLMs to automate pre-call research summaries and post-call documentation, directly attacking that 60%.

---

## Key Themes

### 1. The Problem Was Worth Solving — but Required Rigorous Scoping

Before writing a line of code, the team ran an extensive value and feasibility analysis. They identified two specific KPIs:
- **Pre-call research time**: from ~9 minutes → target 5 minutes
- **Post-call documentation time**: from ~20 minutes → target 15 minutes

Feasibility risks identified upfront:
- **Data integration**: 9 disparate clinical, eligibility, and social determinants of health systems needed to be unified.
- **Workflow integration**: The tool had to embed into existing care manager workflows — not become yet another system to navigate.
- **Change management**: Clinician trust and adoption are notoriously hard. One bad experience and clinicians abandon AI tools entirely.

### 2. A Two-Stage Governance Process That Actually Works

Oscar Health implemented a formal governance gate before any AI moves to production:

**Stage 1 — Technical Subcommittee:**
A cross-functional group of AI experts reviews the solution for security, transparency, explainability, and risk. They document identified risks and proposed mitigations.

**Stage 2 — AI Governance Committee:**
VP-level and above cross-functional leadership reviews the technical subcommittee's output, holds accountability for signing off on residual risks, and provides final approval for production deployment.

Post-deployment, continuous monitoring remains in place to detect new risks that surface in production. The governance process does not end at go-live.

### 3. Technical Architecture: Four Layers

Lumina was structured into four layers:

| Layer | Role | Key Decisions |
|---|---|---|
| **Presentation** | UI for care managers | Embedded in existing workflow, not a separate app |
| **Orchestration** | Business logic, prompt construction, data assembly | Built model-agnostic to swap LLMs as they evolve or deprecate |
| **LLM** | Inference engine | Guardrails for forbidden topics, PHI handling, safety filters |
| **Data** | Unified pipeline from 9 source systems | Pulls clinical, social, utilization, eligibility data |

**Model selection philosophy:** Build a rigorous, scientific evaluation framework — benchmarking cost, speed, and quality trade-offs — rather than committing to one model forever. The team started on Claude 3.5 Haiku (cheap, slow, underperforming for the workload) and evolved from there with documented justification.

### 4. LLM-as-a-Judge for Evaluation

Because there is no stable ground truth for clinical documentation quality, the team adopted **LLM-as-a-Judge** as their primary automated evaluation signal, alongside behavioral metrics:
- Edit rate and edit size from care managers (more edits = signal something is degrading)
- Call volume, call duration, call time metrics
- Structured invariance, accuracy, comprehensiveness, and redundancy scores in Databricks

These signals were integrated into CI/CD pipelines so that prompt changes could be regression-tested against a collected dataset of real production transcripts before deployment.

### 5. Production Realities: Three Hard Lessons

**Performance trade-offs are unavoidable.**
The "good, cheap, fast — pick two" triangle is real. The team had to establish rigorous metrics to find the right balance across quality, latency, and cost. They maintained a target of ~15-second response time for member summaries.

**Demo data is nothing like production.**
A small, clean test dataset behaves nothing like production with 150 care managers who all have different documentation styles, incomplete data, and edge-case call scenarios ranging from 5 to 90 minutes. The system had to handle incompleteness and inconsistency gracefully, without over-specifying prompts.

**Evaluation monitoring should be built from day one.**
The team's biggest regret was not getting evaluation monitoring stood up earlier. It was the mechanism by which they could identify what was improving, what was degrading, and what production surprises needed immediate attention.

### 6. Design Philosophy: Co-Build with Clinicians

The most important non-technical decision was building *with* clinicians, not *for* them. This meant:
- Involving them in discovery workshops from the earliest phases
- Shadowing actual pre-call and post-call workflows
- Running continuous feedback loops — care managers could flag notes for review
- Incorporating feedback into prompts and business logic through a structured pipeline

The outcome: a care manager quote that summarized the goal perfectly — *"I can stay fully engaged and present [with the member] instead of focusing on writing everything down."*

---

## Outcomes

- **5.75 minutes saved per call** in current production (with improvement still in progress)
- Care managers working at the "top of their licensure" — clinical engagement up, administrative burden down
- Platform in production with live care managers
- Evaluation and monitoring framework extended for reuse across other AI products at Oscar Health

---

## Notable Quotes

> "It's not the technology, but getting the end user to actually use the technology — that's one of the hardest problems to solve."

> "If an AI hallucinates or creates a wrong allergy or a misdiagnosis — that's not just a bug we have to fix, that's an actual patient safety event."

> "Production is all edge cases. Demo data is really clean. As you expand to production, you often don't anticipate all sorts of missing data."

---

## Action Items

### For Software Engineers and ML Engineers
- [ ] Build your orchestration layer model-agnostic from day one — LLM deprecations are inevitable, swapping models should be a configuration change, not a refactor.
- [ ] Integrate LLM-as-a-Judge into your CI/CD pipeline using a dataset of real production inputs — this is how you detect regressions before they reach users.
- [ ] Log every LLM call with full input/output to your data platform — you will need this for debugging, auditing, and fine-tuning.
- [ ] Design for edge cases from the start: incomplete data, missing fields, and wide variance in input length are the norm in production, not exceptions.
- [ ] Use structured outputs (JSON) enforced at the orchestration layer to ensure consistent, parseable LLM responses.

### For Data Engineers
- [ ] Treat data integration as a first-class risk: connecting 9 source systems in healthcare (or equivalent in your domain) requires dedicated pipeline work, not an afterthought.
- [ ] Build pipelines that handle inconsistent formats, missing values, and schema drift gracefully.
- [ ] Establish data tagging and lineage standards before AI agents consume the data lake.

### For Product Managers and Technical Leaders
- [ ] Define success metrics (KPIs with specific before/after targets) before building anything — this is what makes ROI demonstrable.
- [ ] Run a formal value and feasibility analysis before committing to build: do you have the data, systems, and resources?
- [ ] Implement a two-stage governance gate (technical review + executive sign-off) before production deployment — this protects both the organization and the end users.
- [ ] Co-design with your end users from discovery through iteration. Clinician trust (or your domain equivalent) cannot be retrofitted.
- [ ] Set up monitoring and evaluation infrastructure during the pilot phase, not after launch.
- [ ] Pull in adjacent teams (cloud ops, app dev, security) earlier than feels necessary — they should be in the room when the problem is being defined.

---

*Transcribed and summarized from Open Source North 2026. Transcript source: Otter.ai.*
