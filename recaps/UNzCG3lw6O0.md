# Building Great Agent Skills: The Missing Manual
**Speaker(s):** Matt Pocock · **Length:** 20:43 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=UNzCG3lw6O0 · **Transcript:** `transcripts/UNzCG3lw6O0.md`

## TL;DR
As "skill hell" sets in, devs and orgs can no longer tell a good skill from a bad one. Pocock's fix is a four-part rubric — trigger, structure, steering, pruning — for authoring and auditing the atomic capability units an agent loads.

## Why it matters for agent builders
Skills are the atomic unit of capability composition in a harness: each is a context pointer the orchestrator may or may not dereference at runtime. Pocock's rubric is effectively a design contract for that composition layer, giving reusable vocabulary — context pointer, leading words, external reference, no-op — for the hard orchestration problems (context budgeting, invocation determinism, step isolation, behavioral steering) that anyone wiring tool catalogs or meta-agent systems hits. Treat it as the missing spec for the skill/tool layer of any harness.

## Key takeaways
- **Two invocation modes, opposed costs.** *Model-invoked* skills leak their description into context every turn (context load — 100 skills = 100 descriptions); *user-invoked* skills stay invisible to the agent but tax the pilot's memory (cognitive load). Pocock defaults to user-invoked to keep agent context lean.
- **Model invocation trades tokens for unpredictability.** The agent may simply skip the context pointer even when the skill is a perfect fit, forcing you to eval "was this called at the right time" — a whole class of problem user-invocation eliminates.
- **Structure = steps + reference.** Every skill decomposes into a step-by-step procedure plus supporting reference material; separating them makes skills auditable and reusable.
- **Branch by use-case; hide branch-only reference behind external pointers.** Reference used on only one code path (e.g., an ADR template inside a domain-modeling skill) lives in a separate markdown file the agent pulls only when needed — token economy for multi-purpose skills.
- **Steering lives in "leading words" (leitwort).** Dense phrases like "vertical slice" get echoed back in the agent's reasoning traces and reshape its behavior; verify in the trace and iterate the vocabulary.
- **Boost per-step legwork by hiding future steps.** Splitting "ask clarifying questions" off from "create the plan" into separate skills stops the agent shortcutting a phase because it can already see the end goal.
- **Prune by deletion test.** Bloat comes from duplication (no single source of truth), sediment (everyone adds, no one deletes), and no-ops — paragraphs that change nothing if removed, especially common in agent-authored skills.

## Quotable
> "Every time you add a model-invoked skill into your agent's environment, it increases... the context load on that agent... and you get a cost in unpredictability."

> "A leading word... the agent will repeat the leading word back to itself as part of its thinking tokens... and that then goes and changes its behavior."

## Bottom line
Required viewing for anyone building the skill/tool layer of an agent harness — it hands you the missing design rubric for turning fuzzy operating procedures into deterministic, token-efficient capabilities.
