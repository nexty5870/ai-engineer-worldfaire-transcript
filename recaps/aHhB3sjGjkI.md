# Agents Building Agents
**Speaker(s):** Alfonso Graziano (Nearform) · **Length:** 30:14 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=aHhB3sjGjkI · **Transcript:** `transcripts/aHhB3sjGjkI.md`

## TL;DR
Graziano's thesis is that agent quality is a systems-engineering problem, not a prompt problem: a coding agent (Claude Code) iteratively rewrites the target agent's prompts, tools, and logic against a golden dataset, while live-user traces feed back as new regression tests. Reliability comes from harness engineering, not better prompting.

## Why it matters for agent builders
This is meta-agent architecture made concrete — an agent (the coding agent) treats another agent (the target) as a software artifact it can branch, eval, and roll back, applying the SRE loop to non-deterministic systems. For harness and multi-agent builders the payoff is a repeatable improvement pipeline: golden datasets plus scorers give a measurable baseline, and a self-improving loop plus a live-trace clustering workflow turn "the agent is flaky" into a triaged changelog of fixes. It argues agent iterability is a property you design the codebase for.

## Key takeaways
- An agent is an LLM + tools + context in an agentic loop; the hard part is the surrounding system (evals, observability, governance), not the model weights.
- A golden dataset + scorers act as the test suite for non-deterministic systems — inputs, expected outputs (including expected tool calls and parameter chains), graded into a baseline to catch regressions.
- AutoAgent: a coding agent runs evals, forms one hypothesis per git branch, edits the target's prompts/tools/logic, reruns, and commits or rolls back — lifting a toy agent 18%→83% and a production agent 67%→86% (≈+10% over the human optimum).
- Each iteration writes a `report.md` plus a shared memory file, so hypotheses survive failure; a human can read a promising-but-failed hypothesis and steer the next run.
- The live-data pipeline: collect user feedback and SME trace annotations, cluster failure modes, validate clusters with SMEs, then let the coding agent fix and promote each failure into the golden dataset as a regression guard.
- Harness engineering is the enabler: spec-driven dev (one spec per failure mode), quality gates (lint/unit/eval/LLM code review), context engineering, and observability.
- Given context plus regression tests, a coding agent can fix an entire failure cluster in a single prompt; AutoAgent drafts PRs for the harder clusters.

## Quotable
> "AI is very good at building any type of software, and given that AI agents is just one type of software... we are using AI to build AI."
> "Updating the golden or the scorers just to let the eval pass is not a good idea, so we want to enforce... the AI agent to not do that."

## Bottom line
Watch it — one of the clearest blueprints for treating agent reliability as a closed-loop systems problem, pairing a meta-agent (coding agent) with a live-trace feedback pipeline you can copy directly into your own harness.
