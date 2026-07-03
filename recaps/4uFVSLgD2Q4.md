# Agents in Production: How OpenGov Built and Scaled OG Assist
**Speaker(s):** Gabe De Mesa (OpenGov) · **Length:** 18:29 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=4uFVSLgD2Q4 · **Transcript:** `transcripts/4uFVSLgD2Q4.md`

## TL;DR
OpenGov's Gabe De Mesa tears down OG Assist, a chat agent embedded across every ERP product (budgeting, procurement, asset management, permitting) for government customers. The load-bearing move: abandoning LangGraph for a hand-built, Effect-native agent loop that gives the team full control over orchestration, tracing, and safety in production.

## Why it matters for agent builders
This is a rare production teardown of a real harness — a custom agent loop, model hot-swapping via dependency injection, deterministic human-in-the-loop interrupts, and per-suite tool/skill registration. Those are exactly the levers an agent-systems engineer needs once a demo has to scale across many product surfaces and tenants, and De Mesa is candid about why the off-the-shelf framework stopped fitting.

## Key takeaways
- **Custom harness over framework:** migrated off LangGraph to an Effect-native loop for "full agency" — fine-grained control once use cases and feature needs outgrew the framework.
- **Effect as the substrate:** the TS library bakes schema (Zod-like), error handling, structured concurrency, logging, and tracing into every loop function, so those concerns propagate for free.
- **DI for models:** Effect AI's chat + language-model split lets them hot-swap providers without rewriting the loop.
- **A2A as the agent contract:** Google's agent-to-agent protocol (agent cards with name/description) unified front-end and back-end against one spec, with A2UI and metadata extensions powering generative UI.
- **Deterministic HITL:** the loop is programmatically interrupted for tool-call approval on mutating actions — explicit accept/reject gates keep humans in the driver's seat.
- **Ephemeral sandboxes:** on-demand isolated containers for code execution and file creation, torn down after each run to protect production.
- **Rolling summarization for context:** a running summary plus the N-minus-recent messages, with recall over the summary for long-conversation memory instead of stuffing the whole history.
- **Tracing + CI-gated evals:** Effect spans auto-feed drill-down traces across services; automated evals in CI assert tool-call behavior on real completions, paired with thumbs-up/down feedback signal.

## Quotable
> "Shipping is the start, not the finish."
> "We believe that tools and skills are really all you need."

## Bottom line
A dense, practical harness walkthrough from a team running agents in real government-ERP production — watch it for the LangGraph-to-custom-loop reasoning and the A2A/HITL/sandbox patterns that make multi-suite scaling tractable.
