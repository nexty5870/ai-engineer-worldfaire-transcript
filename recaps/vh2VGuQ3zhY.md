# The 100-Tool Agent Is a Trap
**Speaker(s):** Sohail Shaikh & Ankush Rastogi (Prosodica) · **Length:** 28:27 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v?vh2VGuQ3zhY · **Transcript:** `transcripts/vh2VGuQ3zhY.md`

## TL;DR
Loading every tool schema into every prompt—the "Fat Agent"—collapses past ~50 tools: selection accuracy falls from 78% at 10 tools to 13.6% at 741, latency pushes past 5s to first token, and prompts bloat to ~127K tokens of pure schema. The fix is **semantic routing** ("RAG for tools"), which retrieves only 3–5 relevant tools per query and holds accuracy near 83% regardless of catalog size.

## Why it matters for agent builders
This is a load-bearing decision about *where tool selection lives in your harness*. The talk reframes tool confusion as an architecture problem, not a prompt-engineering one—the model isn't dumb, it's being forced to reason over irrelevant tools. For anyone running an agent loop or multi-agent system with a growing tool catalog, semantic routing is a one-sprint migration that stabilizes latency, cost, and accuracy simultaneously, and it composes cleanly with MCP-style on-demand tool loading.

## Key takeaways
- **The Fat Agent anti-pattern:** every function name, description, and JSON schema sits in the system prompt on every request, needed or not. Usable at ~10 tools, broken by ~50.
- **Quantified collapse:** accuracy 78% → 40% (100 tools) → 13.6% (741 tools); 741 tools cost ~127K tokens of schema *before* the user's question is even considered.
- **Root cause is "lost in the middle"** — models attend to prompt start/end and unreliably use tools packed into the middle. Compounded by latency (TTFT > 5s at 500 tools) and cost (billions of tokens/day at 100K requests).
- **Semantic routing = RAG for tools.** Offline: embed each tool description into a vector index (Qdrant/Pinecone/Chroma). Runtime: embed the query, run nearest-neighbor search, return top-K, inject only those schemas into the model call.
- **Just-in-time context injection** is the context-management layer: load tools only after the query is known — same principle as lazy loading / JIT compilation, applied to the prompt.
- **Benchmark result:** router accuracy holds ~83% across all catalog sizes while the Fat Agent line dives; TTFT stays flat. K=5 is the strong default (sweep K at 3/5/10; smaller K = faster/cheaper, larger K recovers edge cases).
- **6-step production checklist:** catalog tools (name/description/schema/owner/version) → build index → write router → wire it into the agent loop so the tool list comes from the router, not a hardcoded catalog → evaluate on a real test set → log and monitor misses/fallbacks. Described as "not a six-month rewrite; a focused sprint."
- **Guardrails:** handle router misses by widening K or running a second retrieval pass; write descriptions in the user's actual words (intent + action + entities); re-embed when schemas change; and skip routing entirely below ~20 tools where static loading is still fine.

## Quotable
> "The design does not fail because one tool is badly written, it fails because every request is forced to carry the entire catalog."
> "The catalog can grow, but the model's working set should stay small."

## Bottom line
Watch it — it's the clearest, most quantified case for moving tool selection out of the system prompt and into a retrieval layer, and a cheap architectural upgrade for any agent whose catalog is starting to hurt.
