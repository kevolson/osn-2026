# Spec-Driven Development: Building AI-Assisted Systems That Don't Kill Your Patients

**Conference:** Open Source North 2026
**Speaker:** Justin Grahams — Founder, Lab 651 (mobile/cloud AI engineering); Executive Director, Applied AI (nonprofit, 5,000+ members)

---

## Overview

This session opened with a haunting scenario: 2:47 AM, room 412, insulin overdue — and the alert system showing nothing wrong. The root cause wasn't the developer. It wasn't the timezone bug. It was **the absence of structure**: no explicit requirement captured the UTC constraint, so no test verified it, and no audit trail existed to trace the failure.

Justin Grahams used this framing to make a direct argument about AI-assisted development in 2026: AI is generating more code faster than ever, but the code quality and structural integrity of that code is declining. The antidote is **spec-driven development** — a methodology that forces systems, requirements, and traceability to be established before a line of code is written, with AI serving as the executor of a human-defined specification rather than the architect of the system.

The session demonstrated SpecKit (100K+ GitHub stars), a framework that structures AI coding agents through a formal sequence: Constitution → Specify → Plan → Tasks → Implement.

---

## Key Themes

### 1. The Problem: AI Is Making Bad Engineering Faster

GitHub data cited in the talk (GitHub's published projections):
- AI agents contributed to a **14x increase in commits** — GitHub absorbed 1 billion commits in all of 2025 and is on pace for 14 billion in 2026
- More commits, but **more issues, more code churn** (code committed and revised within two weeks), and **more PR volume without corresponding quality improvements**
- Repos with exposed secrets have increased ~**40%** year-over-year
- AI-assisted code shows more architectural design flaws and more vulnerabilities per 1,000 lines than before the AI-assistance era

The core problem: AI coding agents are extremely good at generating **confident-looking code** that satisfies the test suite — but when there are no well-defined requirements, the tests themselves are written to validate the wrong implementation. The agent builds tests to validate its own misunderstanding.

Additional failure modes:
- No explicit requirements means no tested behavior
- No traceability means no audit trail in regulated environments
- AI compounds errors directionally: if a project starts off-course, AI continues confidently in the wrong direction
- Less refactoring is happening (people are trusting AI output too much) leading to more code duplication, broken DRY principles, and rising complexity

**Key quote that frames the entire talk:**
> "AI doesn't make bad engineering good. It makes bad engineering faster."

### 2. The Solution: Systems-First Engineering

The speaker defined three phases of the right methodology:

1. **Risk-driven requirements** — Specify what the system shall and shall not do. Use consistent language (`shall`, `shall not`). Capture boundary conditions, edge cases, UTC constraints, failure modes. The system must be told what *not* to do; AI responds better to explicit negative constraints than to open-ended descriptions.

2. **Specification** — Translate requirements into a formal, structured document covering behavior, constraints, verification criteria, and user stories. This is the middle of the Venn diagram: it's executable, testable, and traceable.

3. **AI-assisted execution** — Once the specification exists, *then* invite the AI coding agent in. The agent's job is to implement the spec, not invent the design.

The critical observation: most engineers want to jump directly to step 3. That's where the problems compound.

### 3. SpecKit: A Practical Tool for Spec-Driven Development

SpecKit is an open-source framework (100K+ GitHub stars, ~1 year old) that implements spec-driven development as a sequence of structured AI agent invocations. It is available for Claude Code, GitHub Copilot, Gemini, and other LLMs.

**The four-command workflow:**

| Command | What It Does | Output |
|---|---|---|
| `speckit constitution` | Defines governing principles for the system — non-negotiables, safety constraints, regulatory requirements, failure modes the system must never exhibit | `constitution.md` — a contract the LLM references on every subsequent call |
| `speckit specify` | Generates formal requirements from a prompt describing the problem space (not the technical implementation) | `spec/` directory with requirements, user stories, a verification checklist |
| `speckit plan` | Designs the technical architecture — tech stack, data models, component interfaces, implementation decisions with documented rationale | `plan.md`, `research.md` with documented trade-off analysis |
| `speckit tasks` | Decomposes the plan into discrete, parallelizable tasks, each tagged with the requirement(s) it satisfies | Task list with phase assignments and dependency graph |
| `speckit implement` | Executes tasks (can run parallel sub-agents for non-dependent tasks); generates code with inline `@satisfies REQUIREMENT-N` annotations | Source code + test suite + traceability matrix |

**The VS Code extension** provides a sidebar showing the constitution, spec, requirements, and research inline while you code.

### 4. Demo: Medication Dose Alert Monitoring System

The speaker walked through a complete SpecKit run for a safety-critical healthcare system: a medication dose alert monitor that detects overdue insulin doses, maintains an immutable audit log, and handles all state transitions deterministically.

This system intentionally targeted the insulin-at-2AM scenario from the opening — the exact failure mode that spec-driven development is designed to prevent.

**Constitution (what the AI must always respect):**
- All timestamps must be UTC-injected by the system, never derived from device time
- Every state transition must be deterministic and logged in an immutable audit log
- Failure must be explicit (no silent failures); the system must surface alerts even under degraded conditions
- All outputs must satisfy IEC 62304 traceability requirements

**Requirements generated by `speckit specify`:**
- 30 requirements covering state machine transitions, acknowledgment flows, escalation paths, UTC timestamp injection, immutable audit events
- Each requirement in `shall`/`shall not` format
- Each requirement tagged with a hazard it mitigates (e.g., "silent failure → missed dose escalation")
- Verification criteria specified per requirement

**Plan and tasks:**
- Research file with documented rationale for technology choices (TypeScript, Node.js, Vitest, Postgres)
- 35 tasks in dependency-ordered phases; non-dependent tasks marked for parallel execution
- Each task tagged with the requirement(s) it implements

**Generated code (Task 20: Detection Agent):**
- `detect.ts` with inline `@satisfies REQUIREMENT-N` JSDoc annotations
- UTC timestamps injected externally (not read from device) — the exact bug that caused the insulin scenario
- Comparison logic uses milliseconds to avoid floating-point rounding
- Immutable audit log entries generated at each state transition

**Traceability matrix:**
- Live `requirements.md` showing each requirement, its completion status, the source file and function implementing it, and the test(s) verifying it
- Updated automatically as tasks are completed

**Test results:**
- 60 tests, 60 passing
- No timezone-related assumptions anywhere in the test suite

### 5. The V-Model and Regulated Industries

For engineers in healthcare, fintech, aviation, military, or any regulated environment, the V-model requires that each requirement be traceable to a verification artifact. SpecKit's output structure directly satisfies this: each requirement has a corresponding test, an implementation reference, and a completion status. The traceability matrix is the V-model artifact.

Conventional AI-assisted development produces code that must then be retroactively mapped to requirements for compliance — a slow, error-prone, expensive process. Spec-driven development builds the traceability as a byproduct of the development process itself.

---

## Resources and Community

- **SpecKit** — GitHub (100K+ stars); run `speckit init` in any project directory to get started
- **Applied AI** — nonprofit at `appliedai.mn`; 5,000+ members in Minnesota; meetups, podcast, community for AI practitioners
- **AMUS IDE** — has a native spec-driven development mode
- All session source code is on GitHub (QR code shown at session end); includes the complete medication dose alert system with constitution, spec, plan, tasks, source, and tests

---

## Notable Quotes

> "The root cause wasn't the developer. It wasn't the timezone. It was the absence of structure — when no requirement captures a constraint, there's no test to verify it and no trace to follow."

> "AI is really good at generating confident-looking code. The problem is it's also good at writing tests that validate the wrong implementation."

> "If you start a project off in the wrong direction, AI is very good at continuing to follow the missteps you put in there."

> "AI can document the code and tie it back to specific requirements in a way that's very hard for a human to do while simultaneously writing the function."

> "When you take a look at this traceability matrix, I feel a lot more confident as I spot-check the code. You can run Claude back over it if you want."

---

## Action Items

### For Software Engineers
- [ ] Install SpecKit this week and run it on a small personal or side project — `speckit init`, then `constitution`, `specify`, `plan`, and `tasks`. See what requirements and architecture it surfaces before writing code.
- [ ] Before your next feature, write 5-10 requirements in `shall`/`shall not` format. Run them through `speckit specify` to expand them into a full spec with verification criteria.
- [ ] Add `@satisfies REQUIREMENT-N` annotations to functions in your current codebase — even retroactively, this makes AI refactoring safer and intent clearer.
- [ ] Stop trusting test-pass as a proxy for correct behavior when requirements aren't written down. Tests that validate a wrong implementation pass 100% of the time.
- [ ] If you use Claude Code, Copilot, or another AI coding agent in "plan mode," consider whether SpecKit's structured approach would give you more control and traceability.

### For Data Engineers
- [ ] Apply the spec-driven methodology to data pipeline requirements: define what transformations *shall* and *shall not* do, especially around time zones, null handling, and schema enforcement.
- [ ] Build traceability into your pipeline code: which requirement does this transformation satisfy? Which test verifies it?
- [ ] For regulated data (HIPAA, financial, PII): establish a constitution-equivalent for your pipelines that defines non-negotiables before any AI generates ETL code.

### For Senior Technical Leaders
- [ ] Make spec-driven development part of your AI coding standards — especially for any customer-facing, safety-critical, or regulated system. AI will generate code either way; the question is whether it generates code against a specification or against a vague description.
- [ ] Audit your current AI-assisted PRs: is there a requirements document behind the code? If not, you are accumulating invisible technical debt.
- [ ] For new features and greenfield work: require a SpecKit (or equivalent) constitution + specification before any implementation begins. Existing code can stay as-is; start the new methodology going forward.
- [ ] Track code churn and issue rates on AI-assisted code vs. spec-driven AI-assisted code. The GitHub data suggests the difference is measurable.
- [ ] For teams in regulated industries: evaluate whether SpecKit's traceability matrix output satisfies your V-model or IEC 62304 compliance requirements. It may significantly reduce validation overhead.
- [ ] Check out the Applied AI nonprofit (`appliedai.mn`) as a resource for your team's AI practice development.

---

*Transcribed and summarized from Open Source North 2026. Transcript source: Otter.ai.*
