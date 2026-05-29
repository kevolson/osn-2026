# LLM Observability with OpenTelemetry

**Conference:** Open Source North 2026
**Speaker:** Mickey Andre — Sales Engineer, Datadog

---

## Overview

This session addressed one of the most underserved problems in production AI: *you shipped the AI feature, users seem to like it, but you have almost no idea what's actually happening inside.* Drawing on direct customer experience at Datadog — where LLM span volume grew 10x in a single year — Mickey Andre walked through why the observability gap exists, what OpenTelemetry's Gen AI semantic conventions provide, how to instrument an application, and what lessons the community has learned the hard way.

The session was grounded, practical, and included a live demo of a multi-agent travel planner application instrumented with OpenTelemetry and visualized in Datadog. It ended with concrete getting-started resources.

---

## Key Themes

### 1. The Observability Gap Is Structural, Not a Skills Problem

Teams running AI in production are flying blind — not because they are careless, but because:
- The tools, practices, and mindsets for AI observability haven't caught up with the pace of AI adoption
- Managed services (OpenAI, Bedrock, etc.) make it trivial to start but hard to observe
- New models, frameworks, and tools appear faster than instrumentation standards stabilize
- Pressure to ship quickly widens the gap between "it works in demo" and "I understand what it's doing in production"

**Datadog's state of AI engineering report** (from >1,000 customers):
- Nearly **7 in 10** now run **3+ AI models** in production
- Average tokens per request more than **doubled** for median users
- **~5% of AI model responses fail** in production; nearly 60% of those failures are **avoidable** (primarily rate limiting issues)
- Agent framework adoption **doubled year-over-year**

The result: complexity is increasing faster than the ability to understand it, and small inefficiencies (15% prompt bloat + 30% redundant calls + wrong model choice + untraced chains) compound into massive budget line items at enterprise scale.

### 2. AI Observability vs. Traditional Observability

Traditional observability (logs, metrics, traces) works well for deterministic systems. AI applications introduce fundamentally different challenges:

| Traditional | AI / LLM |
|---|---|
| Deterministic outputs | Probabilistic outputs |
| Objectively correct/incorrect | Quality degrades without warning |
| Structured inputs | Natural language inputs of arbitrary length |
| Stable performance profile | Cost and latency vary per token count and model |

The goal is the same — understand what your system is doing, why it's failing, how to improve it — but the signals are different. Key new signals include:
- Token counts and cost per feature/request/user
- Prompt/completion ratio and model metadata (version, temperature, max tokens)
- Hallucination detection and response quality scores
- PII leakage detection
- Trace chains across multi-step agent pipelines

### 3. OpenTelemetry for Gen AI: Where It Stands

OpenTelemetry (Otel) is the **second most active CNCF project after Kubernetes**, recently reaching graduation status. Its Gen AI semantic conventions have been an evolving story:

- **Early 2024:** Gen AI SIG formed; initial spec landed mid-2024, but missing tools, agents, retrieval
- **Early 2025:** Third-party instrumentation libraries filling gaps with non-standard namespaces
- **Mid-2025:** Major Gen AI Semantic Conventions revision released (versions 1.x through 1.7)

**Critical note:** There were breaking changes before version 1.7. If you are consuming or producing Gen AI spans, target **version 1.7+** — earlier versions have incompatible attribute structures.

**What Otel provides for Gen AI:**
- Standard `gen_ai` namespace attributes: operation name, agent ID/name, model version, system instructions
- Input/output message spans with role (system, user, assistant, tool) and content
- Client span attributes: finish reason, token counts (input/output), cache status
- Frameworks like AWS Strands now emit Otel spans natively — no third-party wrapper needed

**Trade-offs of using Otel:**
- Vendor neutrality and portability (send traces to one backend, logs to another)
- Community-driven, widely supported
- Some features not yet covered by Otel signals (profiling, security, DB monitoring)
- Semantic conventions still maturing; some instrumentation libraries are mid-migration
- Observability platforms may remap/transform Otel spans — validate the raw data matches what your backend displays

### 4. Instrumentation Options

**Automatic instrumentation:**
Install the Otel packages for your language, set environment variables (OTLP endpoint, service name, Otel spec version), and initialize the telemetry pipeline. Frameworks with native Otel support (e.g., AWS Strands) emit spans automatically. Minimal code changes required.

```python
# Key environment variables
OTEL_EXPORTER_OTLP_ENDPOINT=<your-backend>
OTEL_SERVICE_NAME=<your-service>
OTEL_SEMCONV_STABILITY_OPT_IN=gen_ai  # Enable Gen AI conventions
```

**Manual instrumentation:**
Create custom spans for business logic not covered by automatic instrumentation. Set span attributes explicitly, add input/output events, and ensure attribute names conform to Otel standards (your observability platform will have mapping expectations).

**Production recommendation:** Use the Otel Collector in front of your application — it provides batching, transformation, and backend decoupling that in-process exporters don't.

### 5. Live Demo: Multi-Agent Travel Planner

The demo used a fictional Minnesota travel activity planner with:
- An **orchestrator agent** coordinating two specialist agents
- A **logistics specialist agent** and an **activities specialist agent**
- Full Otel instrumentation visualized in Datadog

Key observations from the demo:
- **End-to-end trace visibility:** full workflow span → orchestrator → LLM call → tool calls → specialist agents → final synthesis
- **Cost breakdown:** total tokens, cost by provider/model, most expensive tool calls
- **Evaluation signals:** LLM-as-a-Judge running custom evaluations (hallucination, sentiment, toxicity)
- **PII detection:** a social security number appeared in a span — masked automatically, flagged for review
- **Prompt experimentation:** A/B tested two prompt versions; a trimmed prompt improved latency substantially with a modest quality trade-off
- **Prompt versioning:** recent prompt changes and their latency impact visible in the dashboard

### 6. Common Instrumentation Pitfalls

The speaker highlighted real issues seen across Datadog customers:

- **Pre-1.7 semantic convention attributes:** Platforms expecting 1.7+ won't recognize older attribute names; spans may appear but dashboards break.
- **Proprietary attribute names from third-party libraries:** Libraries created before the Otel spec stabilized used their own namespaces. Migration is in progress but incomplete. Validate raw span JSON against the official spec.
- **Span processors transforming Otel before backend ingestion:** Even if the initial span is correct, a processor in your pipeline may transform it. Check what actually lands in your backend, not just what was emitted.
- **Duplicated spans from wrapper libraries:** If your framework now emits native Otel spans, any wrapper you have may be doubling them. Remove wrappers when frameworks go native.
- **Ad-hoc in-house instrumentation quality varies widely:** Teams building custom agent instrumentation often use inconsistent attribute keys, omit token counts, or use shapes that don't map to UI views in their observability platform.

---

## Observability Platform Landscape

| Category | Examples |
|---|---|
| Full-stack observability platforms | Datadog, Dynatrace |
| LLM-specific observability | Arize, LangSmith, Grantis |
| Instrumentation SDKs | OpenTelemetry SDKs (Python, JS, Go, Java, etc.) |
| AI gateways / proxies | Sit in front of LLM calls for routing, rate limiting, absorption |
| AI security and governance tools | Content filtering, PII redaction, policy enforcement |

Most production setups use multiple layers — not all needs are met by a single tool.

---

## Getting Started Resources

- **OpenTelemetry demo app** — deployable reference implementation maintained by the Otel community; great learning resource, easy to extend with Gen AI spans
- **Datadog Learning Center** — free courses including "Understanding OpenTelemetry" and an LLM observability learning path (includes a playground with a temporary Datadog account)
- **Datadog `laptop`** — new open-source CLI tool (released last week at time of talk) for local Otel visibility without a full backend
- AWS Strands documentation for native Otel Gen AI span emission

---

## Notable Quotes

> "Your team ships an exciting new AI feature, works great in demo, users love it — but what's really happening inside? We are still seeing that a lot of people really don't know."

> "A 15% prompt bloat, plus 30% redundant calls, plus 8% wasted resources, plus the wrong model choice, plus untraced chains — at enterprise scale, small inefficiencies become huge budget items."

> "Traditional observability deals with deterministic structured systems. But now we've got systems that are non-deterministic. Quality can degrade without warning."

---

## Action Items

### For Software Engineers Building AI Features
- [ ] Instrument your AI application with OpenTelemetry from the start — retrofitting observability is significantly harder than building it in.
- [ ] Target Otel Gen AI semantic conventions **version 1.7+**; do not rely on pre-1.7 attributes for platform compatibility.
- [ ] Validate raw span JSON against the official Otel spec — don't assume your platform's dashboard accurately reflects what was emitted.
- [ ] If your framework (e.g., AWS Strands) now emits native Otel spans, audit and remove any third-party wrapper libraries that may be duplicating spans.
- [ ] Add custom spans for business logic not covered by automatic instrumentation: user intent parsing, fallback logic, retry logic.

### For Data Engineers and Platform Teams
- [ ] Set up the Otel Collector in production for batching, transformation, and backend decoupling — don't rely solely on in-process exporters.
- [ ] Build LLM-as-a-Judge evaluation pipelines and integrate them with your CI/CD system so prompt changes are regression-tested against real production data.
- [ ] Track edit rate and edit volume if users can revise AI outputs — rising edits are an early signal of degrading quality.
- [ ] Monitor cost per request/feature/user from day one; rate limiting (responsible for ~60% of production failures in the Datadog dataset) is the first thing to instrument.

### For Senior Technical Leaders
- [ ] Assess whether your team falls into the "7 in 10" running 3+ models without unified observability — and treat closing that gap as a reliability investment, not a nice-to-have.
- [ ] Require LLM observability infrastructure as part of the definition of "production-ready" for any AI feature. An AI feature without tracing is not production-ready.
- [ ] Standardize on OpenTelemetry for AI instrumentation across teams — avoid having team A and team B building incompatible observability solutions in parallel.
- [ ] Budget for prompt experimentation infrastructure (A/B testing, versioning, regression detection) — the Datadog demo showed that trimming a prompt can reduce latency substantially; you need data to make these calls.

---

*Transcribed and summarized from Open Source North 2026. Transcript source: Otter.ai.*
