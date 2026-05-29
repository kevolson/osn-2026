# AI Adoption Strategy Workshop

**Conference:** Open Source North 2026
**Speaker:** Senior Solutions Architect / AI Strategist, Evolving Solutions

---

## Overview

This workshop-style session tackled the foundational question facing most engineering and operations teams: *how ready is your organization to actually adopt AI at scale?* The speaker — a self-described "AI wizard" with a background in highly regulated utility environments — framed AI readiness not as a model selection problem but as an **operational maturity problem**. Through candid personal stories and interactive audience Q&A, the talk covered a four-phase readiness framework: Data → Visibility → Automation → Optimization, with an "Iteration" loop that ties them together.

The central thesis: organizations that fail at AI are not failing because they picked the wrong model — they are failing because their data is scattered, their systems are opaque, and their processes live in tribal knowledge. AI in this environment doesn't generate insight; it generates *bad answers faster*.

---

## Key Themes

### 1. Data Quality Is the Foundational Dependency

The speaker opened with a personal story: while evaluating an agentic IDE, they accidentally pointed it at an entire code folder containing 50 unrelated repositories. The agent burned through nearly 100,000 tokens in four hours attempting to contextualize everything — a direct analog to what happens at enterprise scale when AI agents are given poorly scoped, untagged, or duplicated data.

**Core principles:**
- Data must be **pristine, well-tagged, and non-duplicative** before AI can be effective.
- "Data rich but pocketed" organizations — strong data in silos, fragile data across systems — are common. Cross-organizational accessibility patterns are critical.
- AI agents should be treated like interns: scoped access only, governed identity, no blanket permissions.
- A real incident was cited where an agent built without proper data governance exposed the entire company's salary data while performing what should have been an infrastructure task.

### 2. Visibility vs. Observability

The speaker made a deliberate distinction: *observability* means knowing an event happened; *visibility* means knowing why it happened. A NOC dashboard firing color-coded alerts is observability. Knowing that a Tomcat server failure — not the network, not the firewall — is the root cause of an application outage is visibility.

**Practical guidance:**
- Audit your current monitoring stack top-to-bottom: network → infrastructure → integrations → applications → customer-facing systems.
- Security teams tend to have the best purpose-built visibility tools; most other functions do not.
- Visibility is a prerequisite for meaningful automation and AI — you cannot automate what you cannot diagnose.

### 3. Automation as the Bridge to AI

The speaker positioned automation as the intermediate layer between operational hygiene and AI deployment. Without documented, repeatable processes, automation fails — and AI layered on top of failed automation compounds the problem.

Key guardrails:
- Keep humans in the loop on automations before going fully autonomous.
- Don't automate tribal knowledge. If "call Steve when X happens" is the current process, you're not ready.
- Eat your own cooking: the speaker's team automated their own processes first before rolling out to customers.

### 4. Optimization as a Planned Activity, Not Tech Debt

A recurring theme was the industry tendency to ship, then never revisit. The speaker advocates building a ~15% per-cycle optimization budget into engineering practice and establishing a firm three-month review cadence. This is framed not as tech debt cleanup but as staying ahead of the curve.

**Quote from audience Q&A:**
> "If you plan into your cycles optimization of whatever it is — your data, your visibility — you build that into your practice. It actually becomes a tech debt *eliminator*."

### 5. Understanding Data Interdependencies Before Deploying Agents

A significant portion of the session addressed how organizations routinely underestimate the downstream impact of their data flows. The speaker described encountering systems at a utility company where a data set unexpectedly touched five downstream consumers — a risk that becomes a critical vulnerability when AI agents are given broad access.

An audience member shared a related pattern: a team exploring AI ops agents quickly discovered that exposing the agent to all available data produced hallucinations at scale, and the solution was an orchestrator-with-narrow-agents architecture.

---

## Practical Framework: The Four Phases

| Phase | What It Means | Readiness Signal |
|---|---|---|
| **Data** | Clean, tagged, governed, non-duplicative data in accessible patterns | No siloed pockets; agents have scoped identities |
| **Visibility** | Root-cause-capable observability across the full stack | Can answer *why*, not just *that* an event occurred |
| **Automation** | Documented processes with approval gates before full autonomy | At least one area fully automated and validated |
| **Optimization** | Planned review cycles built into engineering cadence | 15% time budget per cycle; three-month review rhythm |

The **Iteration** phase wraps the cycle: once you've validated one domain, repeat the process in an adjacent area. Start with the area of highest data quality and clearest process documentation.

---

## Notable Quotes

> "You can have the most sophisticated models in the world, but if your data is scattered, your systems are invisible, and your operations are manual — AI just becomes a really expensive Oracle without any context. You're going to get bad results faster."

> "This is where operations moves from being a cost center to actually being an organizational competitive advantage."

> "Think of your AI agents like an intern. Would you bring an intern in and say, 'Here — you have full access to everything'?"

---

## Action Items

### For Data Engineers and Platform Teams
- [ ] Audit all data sources your AI agents will consume — remove or tag irrelevant data before deployment.
- [ ] Implement scoped identity and access policies for every AI agent: least-privilege data access only.
- [ ] Build a data dependency map that includes secondary and tertiary consumers — before agents interact with any dataset.
- [ ] Establish data tagging standards now; tags are the guardrails that make large data lakes AI-ready.

### For Software Engineers and Architects
- [ ] Evaluate your current monitoring stack against the visibility bar: can you trace from symptom to root cause without a 15-person conference call?
- [ ] Before adding AI to any workflow, document the underlying process in enough detail that automation could follow it without human intervention.
- [ ] Use agentic IDEs with a scoped context window — point them at the right repo, not your entire code folder.
- [ ] Embed security and governance standards directly into repository documentation so AI coding agents reference them automatically.

### For Senior Technical Leaders
- [ ] Use the four-phase framework (Data → Visibility → Automation → Optimization) as an AI readiness assessment for your org or team.
- [ ] Identify one "pocket" of clean data and well-documented process to run an AI pilot — don't try to boil the ocean.
- [ ] Build the optimization cycle into your engineering cadence as a first-class activity, not a backlog item.
- [ ] Frame the role shift clearly to your teams: engineers are becoming orchestrators and quality gatekeepers, not just code writers.
- [ ] Require AI agents to carry governed identities with explicit, scoped data permissions — treat them as you would a human employee with need-to-know access.

---

*Transcribed and summarized from Open Source North 2026. Transcript source: Otter.ai.*
