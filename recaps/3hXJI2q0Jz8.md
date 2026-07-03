# Recursive Coding Agents
**Speaker(s):** Raymond Weitekamp (OpenProse / Rawworks) · **Length:** 23:48 · **Tier 1 — CORE**
**Video:** https://www.youtube.com/watch?v=3hXJI2q0Jz8 · **Transcript:** `transcripts/3hXJI2q0Jz8.md`

## TL;DR
Recursive Language Models (RLMs) — where the context is the object of computation and an agent manipulates it symbolically by spawning sub-agents that themselves call sub-agents — are the next paradigm of inference-time compute. Weitekamp argues this same recursion, ported onto coding-agent harnesses, is the missing orchestration layer that turns unreliable "mismanaged geniuses" into trustworthy coworkers.

## Why it matters for agent builders
This is a directly actionable blueprint for harness and orchestration design. The core claim is that reliability, not raw intelligence, is the bottleneck, and that recursion (a harness calling an exact copy of itself to decompose, verify, and merge work) is the cheapest known lever for closing that gap — a 9B model-as-RLM can beat Opus on long-reasoning tasks. For anyone building multi-agent or meta-agent systems, it offers a concrete rubric (externalized prompt, executable env, model-decided decomposition, symbolic state) plus working implementations across Pi, Claude Code dynamic workflows, and OpenProse.

## Key takeaways
- **RLM = context-as-object-of-computation.** The full prompt is a variable (a file, or many files); the agent explores it symbolically via a REPL rather than reading it all into the context window, then recurses into sub-LLMs/sub-RLMs to pick apart and reassemble the answer.
- **Reasoning and tool-calling unify.** RLMs collapse the chain-of-thought → reasoning-tokens lineage into "code execution *is* the reasoning," framing recursion as the new test-time/inference-time compute.
- **Empirical power is extreme.** Oolong processes tens of millions of tokens beyond the context window; an unmodified RLM harness is itself a top-10 memory system; on the LongCOT benchmark, Qwen 3.5-9B as an RLM beats Opus and GPT 5.4 as plain LLMs.
- **"Too hot to benchmark."** Symbolica's Agentica hit ~30% on ARC-AGI 3 within hours of release when frontier LLMs sat at 2-3%, forcing a separate open-harness leaderboard because rule-purist evals banned tool calling.
- **An RLM rubric.** Executable environment, externalized prompt, code (not the model) issuing calls, the *model* choosing the decomposition, and state kept symbolic — rule out plain LLMs/RAG, and rule out hard-coded MapReduce (e.g. LambdaRLM) where decomposition isn't model-decided.
- **Recursive coding agents = the harness calling itself.** Implemented as Y-Pi (Y-combinator + Pi, the minimal agent) via a pure Pi extension, and paralleled by DSPy.rlm, Axe's agent-native TypeScript recursion, and Dan's Unix-RLM (pure Bash, Linux FS as environment).
- **OpenProse makes any agent an RLM.** A markdown "programming language" compiled by the coding agent itself, where sub-agent work, parent-session verification, and skills/tools are declared as explicit dependencies in the contract.
- **Claude Code is now arguably an RLM** via dynamic workflows; "A Harness for Every Task" lays out the recursive workflow patterns, and OpenProse offers a vendor-neutral alternative.

## Quotable
> "In an RLM, the context itself is the object of computation."
> "Today's agents are mismanaged geniuses. The intelligence is there, and the missing layer is how do we specify and manage and reuse and verify the work."

## Bottom line
Watch it — it's the tightest available argument that agent reliability is an orchestration problem solvable by making the harness recursive, backed by working code you can lift today.
