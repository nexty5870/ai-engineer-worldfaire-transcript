# The Agentic AI Engineer
**Speaker(s):** Benedikt Sanftl & Burak (Mutagent) · **Length:** 34:49 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=pSto5YaNGUo · **Transcript:** `transcripts/pSto5YaNGUo.md`

## TL;DR
The agentic AI engineer is a meta-agent: an orchestrator that dispatches sub-agents to spec, build, evaluate, diagnose, and optimize other AI agents inside an eval-driven loop — automating the build/test/ship cycle that humans cannot scale once feature count grows.

## Why it matters for agent builders
This is the meta-agent pattern made concrete. Rather than hand-tuning one agent, you build a *system of agents that builds agents*, with the evaluator as the termination gate. For an agent-systems engineer, the load-bearing insight is the spec/impl separation plus an eval suite as the single source of truth — letting the orchestrator swap harnesses (LangGraph today, Hermes/deep-agents tomorrow) and auto-ship green builds without a human in the loop.

## Key takeaways
- **Two loops, one pipeline:** an offline loop (spec → build → eval → optimize) and an online loop (monitor traces → diagnose → feed failures back into optimization); both run agentic.
- **Cold-start vs. existing feature:** new agents begin at the spec stage; existing agents enter at optimization — but both feed the same loop.
- **Spec is the portable contract:** responsibilities, tools/integrations, context requirements, and success criteria are isolated from implementation, so the target harness can change without re-architecting.
- **Eval-driven development = TDD for agents:** the eval suite (metrics + criteria + datasets) is the termination condition — "when is this agent good enough?"
- **Agents as the unblocker:** evaluating 200 dataset items by eye makes the human the bottleneck; the fix is to design loops that let an evaluator agent sift traces autonomously.
- **Trajectory over final answer:** good evals check context completeness and *every tool output* in the trajectory, since one bad tool call corrupts the final result.
- **Actionable over scored:** prefer binary/criterion evals to opaque LLM-as-judge scores — a failed criterion tells you exactly what to fix; if scoring, calibrate the judge.
- **Diagnostics drives the outer loop:** group production failure modes by root cause (prompt section, missing/malfunctioning tools), auto-generate new evals to catch them, then ship only when the suite goes green.
- **Recursive why-chain + assumptions:** the diagnostics agent emits an HTML report with frequency-ranked failures, a recursive root-cause chain, proposed remedies, and an assumptions block — using multi-tier trace filtering to stay cost-efficient.

## Quotable
> "You design loops for your agent, so then they can autonomously work as many of these things in the background. And then your job becomes designing these loops with a clear eval or termination gate."

## Bottom line
A must-watch framing of the meta-agent future: treat agent-building itself as an orchestrated, eval-gated multi-agent system — the spec is the contract, the eval suite is the gate, and the harness is fungible.
