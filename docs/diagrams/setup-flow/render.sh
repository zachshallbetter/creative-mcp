#!/bin/sh
set -eu

# Run from an isolated checkout of this repository.
source_dir=docs/diagrams/setup-flow
output=$(mktemp -d)
definition=.github/projections/creative-setup-flow
mkdir -p .github/projections
mkdir "$definition"
trap 'rm -f "$definition/projection.json"; rmdir "$definition"; rmdir .github/projections 2>/dev/null || true; rm -r "$output"' EXIT

cp "$source_dir/projection.json" "$definition/projection.json"
node "$source_dir/route.mjs" entry > "$output/entry.json"
node "$source_dir/route.mjs" full > "$output/full.json"

projections compare -p creative-setup-flow --before-extraction "$output/entry.json" \
  --after-extraction "$output/full.json" --output "$output/comparison.json"
projections show -p creative-setup-flow --from "$output/full.json" --theme dark \
  --width 350 --png "$output/routes-still-dark.png"
projections show --from "$output/comparison.json" --theme dark \
  --width 350 --height 565 --focus all --fit --fps 8 --frames "$output/frames"
jq -r '.frames | (.[] | "file \(.file)\nduration \(.durationMs / 1000)"), ("file \(.[-1].file)")' \
  "$output/frames/frames.json" > "$output/frames/frames.txt"
ffmpeg -loglevel error -y -f concat -i "$output/frames/frames.txt" -vf format=rgba \
  -fps_mode vfr -plays 0 -f apng "$output/routes-dark.png"
install -m 644 "$output/routes-still-dark.png" "$output/routes-dark.png" "$source_dir"
