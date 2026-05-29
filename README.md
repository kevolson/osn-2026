# Open Source North 2026 — Session Summaries

AI-generated summaries of technical sessions from [Open Source North 2026](https://opensourcenorth.com), written for software developers, data engineers, and senior technical leaders.

## Sessions

| Summary | Topic |
|---|---|
| [AI Adoption Strategy Workshop](summaries/ai-adoption-strategy-workshop.md) | AI readiness framework: Data → Visibility → Automation → Optimization |
| [AI in Healthcare Governance](summaries/ai-in-healthcare-governance.md) | Balancing innovation and governance — Oscar Health's Gen AI care management platform (Lumina) |
| [Cybersecurity and Auto Safety](summaries/cybersecurity-and-auto-safety.md) | Why rational self-interest won't fix cybersecurity, and what will |
| [OpenTelemetry AI Observability](summaries/open-telemetry-ai-observability.md) | LLM observability with OpenTelemetry and Gen AI semantic conventions |
| [Small Language Models Overview](summaries/small-language-models-overview.md) | SLMs as the backbone of agentic AI — architecture, benchmarks, and enterprise strategy |
| [Spec-Driven Development](summaries/spec-driven-development.md) | Building AI-assisted systems with traceability using SpecKit |

Each summary includes key themes, notable quotes, and an **Action Items** section organized by role (software engineers, data engineers, senior technical leaders).

## Convert to PDF

```bash
./convert-to-pdf.sh
```

Requires one of:
- `brew install pandoc wkhtmltopdf` (recommended)
- `brew install pandoc mactex`
- Node.js (`npx md-to-pdf` — no install required)

PDFs are written to `summaries/pdf/`.

## Repository Structure

```
osn-2026/
├── README.md
├── convert-to-pdf.sh       # Markdown → PDF conversion script
├── summaries/              # Session summaries (Markdown)
│   └── pdf/                # Generated PDFs (after running convert script)
└── transcripts/            # Raw Otter.ai transcripts (source material)
```
