#!/usr/bin/env bash
# Formate une vidéo source en 9:16 vertical (1080x1920) prêt pour Reels / Shorts / TikTok
# avec recadrage centré et normalisation audio (-14 LUFS).
#
# Usage :
#   bash .agents/skills/video-edit/scripts/prepare_vertical.sh input.mp4 output_9x16.mp4

set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <input_video> <output_video>" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"

if [[ ! -f "$INPUT" ]]; then
  echo "Erreur : fichier introuvable : $INPUT" >&2
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Erreur : ffmpeg n'est pas installé dans cet environnement." >&2
  exit 1
fi

mkdir -p "$(dirname "$OUTPUT")"

ffmpeg -y -i "$INPUT" \
  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30,format=yuv420p" \
  -af "loudnorm=I=-14:TP=-1.5:LRA=11" \
  -c:v libx264 -preset medium -crf 20 -movflags +faststart \
  -c:a aac -b:a 192k -ar 48000 \
  "$OUTPUT"

echo "Export 9:16 terminé : $OUTPUT"
