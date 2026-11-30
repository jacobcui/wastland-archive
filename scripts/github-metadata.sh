#!/usr/bin/env bash
# Apply the GitHub-facing discoverability metadata for this repository.
#
# Repository topics and the description are the single biggest driver of
# "can people find this at all" on GitHub search and Google. They are repository
# settings rather than files, so they are not version-controlled with the code —
# this script is the reproducible source of truth for them.
#
# Requirements: the GitHub CLI (`gh`), authenticated with admin rights on the repo.
#
#   ./scripts/github-metadata.sh            # apply
#   ./scripts/github-metadata.sh --dry-run  # show what would be applied
#
set -euo pipefail

REPO="${REPO:-jacobcui/wastland-archive}"

DESCRIPTION="Offline-first local library to read magazines, PDFs and EPUBs, browse image folders, and play any video. MIT, no account, files never leave your machine."

# Topics: what a human types into GitHub search or Google.
# Mix broad categories (media-player), exact formats (pdf-reader, epub-reader)
# and the differentiators (offline-first, local-first, self-hosted).
TOPICS=(
  offline-first
  local-first
  self-hosted
  media-player
  media-library
  pdf-reader
  epub-reader
  ebook-reader
  magazine-reader
  image-browser
  comic-reader
  video-player
  audio-player
  hls
  ffmpeg
  transcoding
  electron
  desktop-app
  windows
  macos
  vue3
  vuetify
  vite
  privacy
)

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

run() {
  if [[ $DRY_RUN -eq 1 ]]; then
    printf '  would run: %s\n' "$*"
  else
    "$@"
  fi
}

echo "Repository:  $REPO"
echo "Description: $DESCRIPTION"
echo "Topics (${#TOPICS[@]}): ${TOPICS[*]}"
echo

if ! command -v gh >/dev/null 2>&1; then
  echo "error: gh CLI not found. Install from https://cli.github.com" >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "error: not logged in. Run: gh auth login" >&2
  exit 1
fi

echo "==> Setting description, homepage and topics"
run gh repo edit "$REPO" \
  --description "$DESCRIPTION" \
  --homepage "https://github.com/$REPO/releases/latest" \
  --enable-issues \
  --enable-wiki=false \
  --add-topic "$(IFS=,; echo "${TOPICS[*]}")"

echo
echo "==> Done."
echo
echo "Manual steps that have no CLI equivalent (do these in the browser):"
echo "  1. Settings → General → Features → enable Discussions"
echo "     (the issue-template contact link points at a question issue until then)"
echo "  2. Settings → General → Social preview → upload a 1280x640 card"
echo "     (docs/home-en.jpg is a good starting crop; without it, link"
echo "      previews on social and in chat show a bare gray box)"
echo "  3. Releases → latest → confirm the DMG/ZIP assets are attached"
echo "     (v1.4.0 currently publishes with no assets)"
