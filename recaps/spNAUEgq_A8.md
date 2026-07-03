# The Future Is Domain-Specific Agents
**Speaker(s):** Justin Schroeder (StandardAgents) · **Length:** 30:38 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=spNAUEgq_A8 · **Transcript:** `transcripts/spNAUEgq_A8.md`

## TL;DR
Stop inflating one agent's context with every MCP server and skill — that's inheritance, and it breaks at scale. The fix is composition: many small, specialized "domain-specific agents," each with its own loop and minimal context, coordinated by a parent in plain English.

## Why it matters for agent builders
This is a direct argument for multi-agent composition over the single-omniscient-agent pattern. Schroeder reframes the Gmail + Sheets + Notion + GitHub tool pile as a roster of full sub-agents — each with its own prompt, tools, and minimal context — governed by a coordinator. For an orchestration engineer this is the supervisor/worker pattern with three twists: the inter-agent channel is natural language ("hey, get Debbie's last email"), context stays minimal at every tier, and the tree is recursive (a Salesforce agent owns asset-gen and legal sub-agents; legal owns GDPR/OSHA agents). It maps composition-over-inheritance onto primitives you design: sub-agent dispatch, scoped context windows, turn/step rules, message-injecting hooks.

## Key takeaways
- Agents are "deterministic software that harness the non-deterministic results produced by models"; the harness-vs-agent distinction collapses.
- The integration problem drives custom-agent building, but robust ones are hard — orchestration, durable execution, telemetry, portability, and composability fail.
- The standard stack (model → prompt → tools → skills → MCP → messages) is almost entirely context; the field keeps "solving" integration by bloating context or swapping models, not restructuring.
- MCP won the tool-distribution column and little else; skills are markdown docs that degrade agents when stacked too high — so "composition over inheritance" is the proposed escape.
- Composition: per-domain agents (Gmail, Sheets, Figma, travel) each with their own loop and minimal context, coordinated in English — Schroeder reports >80% token efficiency.
- Small models get viable when scoped to one domain — a DeepSeek-class model is ~137x cheaper per task than a frontier model — while per-agent capability limits tighten security and let agents parallelize to thousands of cloud instances.
- Ideal-agent anatomy: a tool layer of functions, prompt-tools (call another LLM, e.g. NanoBanana), and agent-tools; plus hooks (inject time, side effects), agent rules (turn/step/validation limits), and a baked-in sandboxed file system + code execution.
- Prediction: domain-specific agents surge late 2026 and 2027 becomes "the year of multi-agent orchestration," as token costs rose ~29% IQ-adjusted (76% raw) in 2026.

## Quotable
> "Agents are deterministic software that harness the non-deterministic results produced by models in pursuit of some desired objective."

> "We didn't land a man on the moon by giving one guy a ton of tools."

## Bottom line
Watch it — an opinionated manifesto for multi-agent designers: scoped, recursive, English-coordinated domain agents beat one fat context-bloated agent on cost, control, and scale.
