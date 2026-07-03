# AI Engineer World's Fair — Recap Pipeline

A reproducible, open-source pipeline that turns a list of conference talk videos
into a filtered, **speaker-diarized**, recap-ready knowledge base — and ships
social content (Twitter + Skool) from the talks that matter to you.

Built around [`summarize.sh`](https://summarize.sh/) for extraction and **ElevenLabs
Scribe v2** for speaker-diarized transcripts.

> **Conference:** [AI Engineer World's Fair](https://www.ai.engineer/). This repo
> was created to catch up on talks its author couldn't attend in person.

**What's in the box (this run):** 36 talks → 36 diarized transcripts (~12.5 h,
~$2.74 of ElevenLabs) → 9 deep recaps of the core agent-architecture talks →
8 Twitter drafts + 3 Skool discussion posts.

---

## Why this exists

Conference YouTube channels dump dozens of hour-long talks. Watching all of them
is infeasible. This project:

1. **Filters** talks against your stated interests (AI agents, orchestration,
   harnesses, agent layers, multi-agent systems) *before* spending transcription
   budget.
2. **Transcribes** the winners with **speaker diarization** so multi-speaker
   panels and Q&As stay readable.
3. **Recaps** each relevant talk and drafts **Twitter** + **Skool** posts.

## Pipeline

```mermaid
flowchart LR
  A[yt_link.md<br/>raw URLs] --> B[fetch-metadata.sh<br/>yt-dlp, no audio]
  B --> C[data/videos.jsonl<br/>title + duration + desc]
  C --> D{Filter &amp; rank<br/>by relevance}
  D -->|winners| E[transcribe.sh<br/>summarize --diarize elevenlabs]
  E --> F[transcripts/*.md<br/>diarized]
  F --> G[recaps/*.md<br/>+ content/twitter + content/skool]
```

| Stage | Script | Cost | Output |
|---|---|---|---|
| 1. Metadata | `scripts/fetch-metadata.sh` | Free (no audio) | `data/videos.jsonl` |
| 2. Filter | *(analysis)* → see [`recaps/RANKING.md`](recaps/RANKING.md) | Free | `data/selected.txt` |
| 3. Transcribe | `scripts/transcribe.sh` | ElevenLabs credits (~$0.22/h) | `transcripts/<id>.md` |
| 4. Recap + content | *(analysis)* | your time | `recaps/`, `content/` |

## Requirements (tested with)

| Tool | Version used | Notes |
|---|---|---|
| `@steipete/summarize` | **0.21.1** | `--diarize` landed in newer releases; **0.10.0 lacks it.** `npm i -g @steipete/summarize@latest` |
| `yt-dlp` | **2026.06.09** | Must be recent — **YouTube's SABR streaming 403s old builds**, which silently breaks diarization. `pip install -U yt-dlp` |
| `ffmpeg` | any recent | audio extraction for diarization |
| `jq` | any | metadata shaping |
| Node | v22.19.0 | summarize wants ≥24 (warns); v22 ran fine for this pipeline |

## Quickstart

```bash
# 1. Prereqs (install once)
npm i -g @steipete/summarize@latest
pip install -U yt-dlp          # keep yt-dlp fresh or YouTube will 403 you
brew install ffmpeg jq         # macOS; else your package manager

# 2. Configure secrets (NEVER commit .env)
cp .env.example .env
#   edit .env -> ELEVENLABS_API_KEY=...

# 3. Harvest metadata for every URL in yt_link.md (cheap, no audio)
bash scripts/fetch-metadata.sh

# 4. (after filtering) transcribe the talks you care about
bash scripts/transcribe.sh data/selected.txt
#   or:  bash scripts/transcribe.sh <video_id> [<video_id> ...]
```

Transcripts land in `transcripts/<videoId>.md` with `Speaker N:` labels. A
per-video log goes to `transcripts/<videoId>.log`. `transcribe.sh` is idempotent
(skips existing transcripts) and retries once on empty output (transient 403s).

### Troubleshooting

- **Empty transcripts / "text via transcript" in seconds** → yt-dlp hit a YouTube
  403. Update yt-dlp (`pip install -U yt-dlp`). Still failing? Export
  `SUMMARIZE_YT_DLP_COOKIES_FROM_BROWSER=chrome` so yt-dlp passes your cookies.
- **`error: unknown option '--diarize'`** → your `summarize` is too old (≤0.10).
  `npm i -g @steipete/summarize@latest`.

## Recaps

The 9 Tier-1 (core agent-architecture) talks have deep recaps. Start at
[`recaps/INDEX.md`](recaps/INDEX.md), or browse the full ranking in
[`recaps/RANKING.md`](recaps/RANKING.md). Social drafts are in
[`content/twitter/`](content/twitter/tweets.md) and
[`content/skool/`](content/skool/).

## Project layout

```
yt_link.md            # input: one YouTube URL per line
data/
  videos.jsonl        # stage 1: metadata for all videos
  selected.txt        # stage 2: ids chosen for transcription
transcripts/          # stage 3: diarized transcripts (.md per video)
recaps/               # stage 4: per-talk recaps + INDEX.md + RANKING.md
content/
  twitter/            # stage 4: Twitter post drafts
  skool/              # stage 4: Skool community post drafts
scripts/
  fetch-metadata.sh   # stage 1
  transcribe.sh       # stage 3
.env.example          # secret template (committed)
.env                  # real secrets (gitignored)
```

## Filtering criteria

Talks are ranked by relevance to: **AI agents, orchestration, harnesses, agent
layers, multi-agent & meta-agent systems, and the tooling/evals around them.**
Tier 1 = core agent architecture; Tier 2 = strong adjacent (prod agents, memory,
evals, coding-agent systems); Tier 3 = off-core.

## Security

- `.env` (real API keys) is gitignored. Only `.env.example` is committed.
- **Rotate any key that was ever pasted into chat or a commit.**

## License & attribution

MIT — see [`LICENSE`](LICENSE). The diarized **transcripts are derivatives of the
original talks**; they're included for personal/educational catch-up. Attribute
the speakers and the [AI Engineer World's Fair](https://www.ai.engineer/), and
don't redistribute transcripts commercially without the rights holders' consent.
