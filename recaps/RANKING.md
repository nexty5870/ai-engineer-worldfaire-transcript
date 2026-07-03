# Talk Ranking — AI Engineer World's Fair

Ranked against the author's stated interests: **building complex AI agent systems
— orchestration, harnesses, agent layers, multi-agent & meta-agent systems.**

Filtering is about **attention**, not cost: at ElevenLabs Scribe v2's $0.22/hr API
rate, the entire 36-talk set (12.5 h) costs **~$2.74** to diarize. See the scope
note at the bottom.

Legend: **T1** = core agent architecture/orchestration/harness · **T2** = strong
adjacent (prod agents, memory/state, evals, coding-agent systems) · **T3** =
off-core (UX, hardware, domain apps, RAG/data infra).

---

## Tier 1 — CORE (9 talks · 3h29m · ~$0.77)

| # | Title | Speaker | Dur | Why it matters |
|---|---|---|---|---|
| 2 | Building Great Agent Skills: The Missing Manual | (JoinIn AI) | 20:43 | A rubric for high-quality agent *skills*; escaping "skill hell." Skills are the unit of agent capability/orchestration. |
| 4 | The Future Is Domain-Specific Agents | Justin Schroeder | 30:38 | Composition-over-inheritance for agents; composing Gmail+Sheets+Notion+GitHub agents. Multi-agent composition. |
| 6 | Deterministic Infra for Non-Deterministic AI Agents | Nishant Gupta (Meta SIL) | 7:13 | Agents as autonomous systems: reasoning + tool invocation + workflow coordination on production infra. Harness/infra. |
| 7 | The Agentic AI Engineer | Benedikt Sanftl | 34:49 | A multi-agent system that *builds* AI agents in an eval-driven loop. Meta-agent + multi-agent. |
| 26 | Agents Building Agents | Alfonso Graziano | 30:14 | Building agents with coding agents as a *systems* problem; codebase design for agent-iterability. Meta-agent. |
| 28 | The 100-Tool Agent Is a Trap | Prosodica | 28:27 | "Fat Agent" anti-pattern: bloated tool catalogs in the system prompt → latency/cost/reliability. Architecture critique. |
| 31 | Agents in Production: OpenGov OG Assist | Gabe De Mesa | 18:29 | The core agent loop/harness in production at government scale. Production architecture. |
| 33 | The Log Is The Agent | Ishaan Sehgal | 15:11 | Agent identity/state as logs/state, not loop or compute. Novel state-architecture framing. |
| 34 | Recursive Coding Agents | Raymond Weitekamp | 23:48 | Recursive Language Models — inference-time compute for coding-agent reliability. Reasoning architecture. |

## Tier 2 — STRONG (15 talks · 4h52m · ~$1.07)

| # | Title | Speaker | Dur | Why |
|---|---|---|---|---|
| 8 | The Prompt is the Platform | Dominik Tornow | 17:33 | Coding agents synthesize bespoke systems; where they fail vs succeed. |
| 10 | Your Agent Failed in Prod. Good Luck Reproducing It. | Microsoft | 14:09 | Agent execution trajectories, reproducibility, observability. |
| 13 | We Cut 94% of AI Coding Tokens With a Local Code Index | Rajkumar Sakthivel | 10:42 | Context management for coding agents. |
| 14 | Your Agent Is Wasting Tokens and You Don't Know It | Erik Hanchett (AWS) | 5:55 | Agent cost / tool-loop optimization. |
| 17 | AI System Design: From Idea to Production | Apoorva Joshi (MongoDB) | 28:52 | Production AI system design decisions. |
| 20 | Building an Autonomous Engineering Org | Angie Jones | 17:36 | Org-level conversion to agentic engineering. |
| 21 | HTML is All You Need (for Agents to Make Graphics) | Amol Kapoor | 7:00 | Coding agents + geospatial/graphics capability. |
| 22 | Turbocharge Your Agent's Retrieval with TurboQuant | Shashi Jagtap | 14:48 | Agent memory KV-cache quantization. |
| 23 | Using Spec-Driven Development for Production Workflows | Erik Hanchett (AWS) | 17:47 | Planning for complex agent-built features. |
| 24 | User Signal Dies at the Retrieval Boundary | Sonam Pankaj | 15:37 | Agent learning loop, utility-ranked memory. |
| 27 | Browser Agents Don't Need Better Models. Better Eyes. | Kushan Raj | 4:25 | Browser-agent input bottleneck (not model). |
| 30 | Turn 10,994 Notes Into Memory | Paul Iusztin & LF Bouchard | 39:32 | Multi-agent system, open-source ai-research-os, memory. |
| 32 | A Genius With Amnesia | Victor Savkin (Nx) | 19:59 | Agent context/memory problem in large codebases. |
| 35 | Build Systems, Not Code | Angie Jones | 19:38 | Agent-era engineering: systems over code. |
| 36 | The Miranda Hypothesis (persona evals) | Jacob E. Thomas | 58:17 | Character/persona eval failure modes. |

## Tier 3 — ADJACENT / OFF-CORE (12 talks · 4h06m · ~$0.90)

| # | Title | Speaker | Dur | Note |
|---|---|---|---|---|
| 1 | The Prompt Is Still a Punch Card | Ted Johnson | 20:13 | UI/interface philosophy. |
| 3 | Frontier results, on device | RL Nabors (Arize) | 30:51 | Small local vs frontier model selection. |
| 5 | You Can't Prompt the Room | Balázs Horváth | 15:45 | Requirements/people-work. |
| 9 | RL Agent for ETL Pipeline Failures | Anna Marie Benzon | 14:40 | Domain RL-agent application. |
| 11 | Voice In, Visuals Out | Allen Pike | 13:05 | UX. |
| 12 | Multi-Document Correlation for Compliance | Varsha Shah | 19:00 | Domain RAG. |
| 15 | OpenClaw Physical AI Terminal | Lech Kalinowski | 24:35 | Hardware (ESP32). |
| 16 | Bypassing the Multimodal Tax | Abed Matini | 45:47 | RAG/SQL/UI-telemetry infra. |
| 18 | Extended Cache Augmented Generation | Luis Romero-Sevilla | 5:52 | Cache/RAG. |
| 19 | Research to Reality | Vaidas Razgaitis | 14:57 | R&D process. |
| 25 | Structuring the Unstructured | Cedric Clyburn (Red Hat) | 20:40 | Data extraction. |
| 29 | Stop Writing Tone Instructions. Layer Them. | Isadora Martin-Dye | 20:56 | Brand-voice architecture. |

---

## Scope note

Diarized transcription is cheap (~$0.22/hr). The real budget is your attention and
the recaps. Recommended: **transcribe broadly, recap deeply.**

- **Transcribe** T1+T2 (24 talks, 8.4h, ~$1.84) — or all 36 (~$2.74) for a complete
  open-source transcript corpus.
- **Recap + social content** the **Tier 1** core first, then Tier 2 as desired.
