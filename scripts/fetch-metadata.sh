#!/usr/bin/env bash
# Harvest lightweight metadata (titles, duration, description) for every YouTube
# URL in yt_link.md WITHOUT transcribing. Output: data/videos.jsonl
#
# Why this exists: diarized transcription costs ElevenLabs credits per minute of
# audio. We pull cheap metadata first so we can filter talks by relevance before
# spending money. See README.md "Pipeline".
set -euo pipefail
cd "$(dirname "$0")/.."

INPUT="yt_link.md"
OUT="data/videos.jsonl"
mkdir -p data
: > "$OUT"

n=0
while IFS= read -r url; do
  [ -z "$url" ] && continue
  n=$((n + 1))
  echo "[$n] $url" >&2
  # -j = dump-json (one compact JSON blob per video); --skip-download = no media fetch.
  if ! rec=$(yt-dlp --skip-download --no-warnings -j "$url" 2>/dev/null); then
    echo "{\"url\":\"$url\",\"error\":\"yt-dlp failed\"}" >> "$OUT"
    continue
  fi
  echo "$rec" | jq -c '{
    id: .id,
    url: .webpage_url,
    title: .title,
    channel: (.channel // .uploader // null),
    duration: .duration,
    duration_string: .duration_string,
    upload_date: .upload_date,
    view_count: .view_count,
    description: ((.description // "") | .[0:2000])
  }' >> "$OUT"
done < "$INPUT"

echo "Wrote $OUT ($n URLs)." >&2
