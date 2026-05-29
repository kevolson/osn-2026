# Cybersecurity and Auto Safety: Why Rational Self-Interest Won't Fix Security

**Conference:** Open Source North 2026
**Speaker:** Semi-retired security professional; former CISO/security leader; member, ISC2 Code of Professional Conduct Task Force

---

## Overview

This talk drew an extended analogy between the state of automotive safety before Ralph Nader's *Unsafe at Any Speed* (1965) and the current state of cybersecurity — and then went further, using economic theory and empirical insurance data to explain *why* the market alone will never fix the problem. The session blended security strategy, applied economics, safety science, and a concrete call to action for every engineer in the room. It was part history lesson, part data presentation, and part professional organizing pitch.

The core argument: cybersecurity underinvestment is not irrational from any individual manager's perspective. It is a **negative externality problem** — the costs of breaches spill out to third parties who had no say in the security decisions. Fixing this requires mechanisms beyond rational self-interest: regulation, insurance pressure, and professionalization of the engineering workforce.

---

## Key Themes

### 1. The Auto Safety Parallel

In 1965, the auto industry had the engineering knowledge to build safe cars — collapsible steering columns, seat belts, padded dashboards, airbags — but chose not to, because commercial pressures prioritized styling and features. Drivers were blamed for accidents. Aftermarket safety kits existed (you had to know to buy them). Sound familiar?

**Cybersecurity today mirrors 1965 auto:**
- Increasingly frequent security incidents (breach rates up from ~2.5% annually in 2008 to ~10% today)
- The knowledge and tools to secure systems exist — we choose not to deploy them
- Features ship over security
- Aftermarket products fill gaps (CrowdStrike, EDR, SIEMs)
- Users and "human error" absorb the blame

The auto industry changed after Nader's book through a combination of regulation (NHTSA formation), standard-setting bodies (IIHS), and legal liability reform. The speaker argues cybersecurity needs the same combination.

### 2. The Data on Breaches (Scientia IRIS Report)

The speaker drew from the **Scientia Information Risk Insights Study (IRIS)**, a curated dataset of all publicly reported security breaches since 2008:

- Breach frequency is increasing year over year
- The **likelihood** of a breach in any 12-month window has grown from 2.5% (2008) to ~10% (2025+)
- Median breach cost has grown from ~$200K to ~$3M
- 90th percentile has grown from ~$6M to ~$30M

This is a compounding problem: more breaches, more likely to happen to you, and more expensive when they do.

### 3. Why ROI Alone Won't Drive Security Investment

The speaker presented a Monte Carlo simulation of security investment ROI, modeled using the IRIS dataset:

- When you reduce breach likelihood by 50% (a strong control), the return on that investment is:
  - Negative (> -$1M) **15% of the time**
  - Negative or zero **40% of the time**
  - Positive **60% of the time**
  - Positive (> +$1M) **32% of the time**
  - Median return: ~**$60,000**

A rational CISO or CFO with a 10-year tenure horizon, facing this distribution of outcomes, will rationally choose to underinvest in security and invest elsewhere. The variability is too high and the median return too low to justify the spend over competing priorities — unless external pressure forces the investment.

Exception: **high-frequency, low-cost events** (desktop compromises, antivirus ROI) do show clear positive ROI because the frequency is high enough to make the benefit statistically visible.

### 4. The Externality Problem

Security underinvestment is a **negative externality** problem (analogous to industrial pollution): the full cost of a breach is not borne by the organization that made the security decisions. It spills to:
- Business partners (the IRIS paper shows breach blast radius extending to third and fourth-party organizations)
- Customers (largely insulated from direct financial harm — which means no moral outrage to drive change)
- Society broadly (workforce disruption, public services, critical infrastructure)

JPMorgan Chase wrote an open letter in April 2025 to its third-party vendors demanding better security. The speaker's assessment: good luck — JPMorgan doesn't have the leverage to make this happen unilaterally.

### 5. What Actually Works: Evidence-Based Solutions

**From insurance claims data (Coalition/Daniel Woods research):**

1. **Get rid of legacy perimeter appliances (VPNs, traditional firewalls).** Companies using traditional VPN/firewall architectures file claims at up to 10x the rate of companies that have de-perimeterized. De-perimeterization forces adoption of better security practices holistically.

2. **Replace CVSS-based patching with KEV (CISA Known Exploited Vulnerabilities) + EPSS.** CVSS scores don't predict exploitability. The EPSS (Exploit Prediction Scoring System) gives 30-day exploit probability per CVE based on CVE text analysis — a far better prioritization signal.

3. **Phishing-resistant MFA (passkeys).** This is the highest-impact single control. Force it. Don't offer it as an option — make it mandatory. One company forced passkey adoption for all customers, not just employees, with minimal friction.

4. **Avoid running your own infrastructure.** Cloud providers have more security resources than most orgs. For smaller organizations, this is not a debatable trade-off.

5. **Email security matters: Google Workspace outperforms Microsoft** in claims data. This is measured data, not opinion.

**Regulatory precedent that worked: PCI DSS**
The Payment Card Industry Data Security Standard is the best example of regulation that worked, because:
- It's enforceable (card brand contracts control the entire payment ecosystem)
- It's prescriptive (specific, auditable requirements)
- It drove market consolidation (smaller merchants delegated to Stripe/Square to avoid compliance burden)

Retail sector breach costs dropped from a typical breach of $6.5M to $142K over the PCI era — a dramatic outlier compared to other sectors.

**The European Cyber Resilience Act** is the most significant regulatory development globally: it establishes that software products carry **product liability** — meaning you can be sued for defective software that harms users. This doesn't yet apply in the US but sets a precedent.

### 6. Professionalization: The Lever Engineers Actually Control

The speaker spent significant time on the **Hyatt Regency walkway collapse (1981)** — the worst structural engineering failure of the 20th century, killing 114 people. The head structural engineer accepted full personal responsibility even though the design change happened without his knowledge. The result: structural engineering reformed its professional liability standards. PE license holders now carry personal accountability for safety sign-offs.

The argument: software engineers and security professionals can do the same.

**Active efforts:**
- **ISC2 Code of Professional Conduct** (new, distinct from their Code of Ethics): establishes minimum standards of due care as a professional obligation. The speaker joined the task force specifically to make minimum security standards a condition of CISSP certification.
- **IEEE Software Engineering Body of Knowledge (SWEBOK)**: includes a security chapter. Software engineers can adopt this as a professional standard regardless of employer pressure.

Why this matters: if your certification requires minimum security standards, "my boss told me not to" carries less weight. It shifts the professional ground.

---

## Notable Quotes

> "Rational self-interest of companies deciding how much risk they're going to take on may work for them, but it doesn't work for the rest of us."

> "Breach frequency, breach likelihood, and breach cost are all increasing. We are in the security community doing things about this — but incremental progress is not keeping pace."

> "PCI regulation really can work when it's enforceable and very prescriptive."

> "If I push back against my boss and he says 'turn off multi-factor authentication,' and I can lose my certification over it — that puts me on higher moral ground. He's more likely to listen."

---

## Action Items

### For Software Engineers
- [ ] Adopt passkeys/phishing-resistant MFA for any customer-facing authentication you build — don't make it optional.
- [ ] Treat security as part of your professional engineering standard, not a compliance checkbox. Consider engaging with the IEEE SWEBOK security chapter or ISC2 professional standards work.
- [ ] When evaluating dependencies and infrastructure choices, factor in the insurance claims data: legacy VPN/firewall stacks and Microsoft email ecosystems carry measurably higher breach risk.

### For Security Professionals
- [ ] Replace CVSS-based patching prioritization with KEV + EPSS. The data shows CVSS doesn't predict real-world exploitability.
- [ ] Build the business case for de-perimeterization using the 10x claims rate differential — this is now a data argument, not an architecture philosophy argument.
- [ ] Get cyber insurance if you don't have it. Require it of your third-party vendors instead of (or in addition to) spreadsheet-based third-party risk programs.
- [ ] Engage with the ISC2 Code of Professional Conduct work if you hold a CISSP.

### For Data Engineers and Platform Teams
- [ ] Evaluate whether your architecture runs on legacy perimeter appliances — consider the claims rate differential as part of your risk model.
- [ ] Review Google Workspace vs. Microsoft email security posture against your organization's claims/incident history.

### For Senior Technical Leaders
- [ ] Require cyber insurance from all significant third-party vendors — insurance companies will ask harder questions than your TPR spreadsheets.
- [ ] Use the Monte Carlo ROI framework to explain security investment trade-offs to leadership. The distribution matters; a single point estimate misleads.
- [ ] Educate your teams on data-driven security: specific, measurable claims about what controls work (from insurance data) are more persuasive than general threat narratives.
- [ ] Advocate for professionalization within your teams: support engineers who push back on security shortcuts on professional-standards grounds.

---

*Transcribed and summarized from Open Source North 2026. Transcript source: Otter.ai.*
