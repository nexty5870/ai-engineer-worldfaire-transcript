#!/usr/bin/env bash
# Diarized transcription for selected videos via summarize.sh + ElevenLabs Scribe v2.
#
# Usage:
#   bash scripts/transcribe.sh <video_id|url> [<video_id|url> ...]
#   bash scripts/transcribe.sh data/selected.txt        # one id/url per line
#
# Reads ELEVENLABS_API_KEY from .env. Writes diarized transcripts to
# transcripts/<id>.md (and a per-video log to transcripts/<id>.log).
# Idempotent: skips videos that already have a non-empty transcript.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -f .env ]; then set -a; . ./.env; set +a; fi
: "${ELEVENLABS_API_KEY:?ELEVENLABS_API_KEY must be set in .env (copy .env.example)}"

if [ "$#" -eq 0 ]; then
  echo "Usage: $0 <video_id|url> [...]  |  $0 data/selected.txt" >&2
  exit 64
fi

# Resolve args: a single file arg -> read ids/urls from it; else use argv.
items=()
if [ "$#" -eq 1 ] && [ -f "$1" ]; then
  while IFS= read -r line; do
    [ -n "$line" ] && items+=("$line")
  done < "$1"
else
  items=("$@")
fi

mkdir -p transcripts
for item in "${items[@]}"; do
  # Normalize input to a bare 11-char YouTube id for the output filename.
  id="$item"
  case "$id" in
    *watch?v=*) id="${id##*v=}"; id="${id%%&*}" ;;
    *youtu.be/*) id="${id##*youtu.be/}"; id="${id%%\?*}" ;;
  esac

  out="transcripts/${id}.md"
  if [ -s "$out" ]; then echo "skip (exists): $out" >&2; continue; fi

  url="https://www.youtube.com/watch?v=${id}"
  attempt=0
  while :; do
    attempt=$((attempt + 1))
    echo "Transcribing $id (attempt $attempt) ..." >&2
    # --extract skips the LLM pass; --diarize elevenlabs forces ElevenLabs
    # Scribe v2 audio transcription with speaker-change labels.
    summarize "$url" --extract --diarize elevenlabs --no-color \
        > "$out" 2> "transcripts/${id}.log"
    # summarize exits 0 even on extraction failure (e.g. a yt-dlp HTTP 403),
    # leaving a near-empty file. Treat <200 bytes as failure and retry once.
    if [ "$(wc -c < "$out" 2>/dev/null || echo 0)" -ge 200 ]; then
      echo "  ok -> $out ($(wc -c < "$out") bytes)" >&2
      break
    fi
    rm -f "$out"
    if [ "$attempt" -ge 2 ]; then
      echo "  FAILED $id (see transcripts/${id}.log)" >&2
      break
    fi
    echo "  empty/tiny output, retrying once..." >&2
    sleep 3
  done
done
echo "Done." >&2
