#!/usr/bin/env bash
#
# Delete BEA-BOLD-EVOLUTION forks that are safe to remove.
#
# Scope: the "Identified upstreams" forks MINUS the "Keep" forks in
# Reference/Forked-Repositories.md. Each of these is a plain copy whose upstream
# original is recorded in that catalog, so deleting it loses nothing.
#
# NOT included (delete these only after you decide/confirm):
#   - KEEP (9): Euler-Connect, Euler-WebSocket-SDK, TikTok-Live-Api,
#     tiktok-webcast-protobuf, TikTok-Live-Connector, TikTok-Chat-Reader,
#     gotiktoklive, TikTokLiveJava, CopyTikFinity-Overlay-Editor
#   - NEEDS CONFIRMATION (11): skills, agent-skills, agentskills, agent-skillsnew,
#     notebooklm-skill, notebooklm-prompts, ai, mybrain, bot-creator, reaper,
#     manatee  (upstream unconfirmed — pin it before deleting so the reference
#     isn't lost)
#   - Archived non-fork duplicates (may hold unique history — review separately)
#
# Requires: gh CLI authenticated with the delete_repo scope:
#   gh auth refresh -h github.com -s delete_repo
#
# Usage:
#   ./delete-forks.sh          # DRY RUN — prints what would be deleted
#   ./delete-forks.sh --yes    # actually delete
#
# Note: deleting `electron` leaves a cosmetic stale `repository.url` in
# BEA-Live-Guide/package.json (metadata only, not a dependency — no build break).
set -euo pipefail

ORG="BEA-BOLD-EVOLUTION"

REPOS=(
  12-factor-agents
  Agent-Skills-for-Context-Engineering
  anthropic-sdk-typescript
  awesome-notebookLM-prompts
  awesome-react
  bazelisk
  casterlabs-ui
  claude-code
  claude-cookbooks
  claude-plugins-official
  CloakBrowser
  darwinkit
  discord-api-docs
  electron
  examples-next-prisma-starter
  faceswap
  full_web_converter_To_flutter_App
  getting-started-activity
  Local-NotebookLM
  marketingskills
  mcp-obsidian
  notebooklm-mcp-secure
  notebooklm-py
  obs-studio
  openclaw
  prompts.chat
  Scrapegraph-ai
  stripe-node
  tailwindcss
  tiktok-business-api-sdk
  training-video-generator
  update.electronjs.org
)

DRY_RUN=1
[[ "${1:-}" == "--yes" ]] && DRY_RUN=0

echo "Targeted for deletion: ${#REPOS[@]} repos in $ORG"
if [[ $DRY_RUN -eq 1 ]]; then
  echo "(dry run — nothing will be deleted; re-run with --yes to delete)"
fi
echo

for r in "${REPOS[@]}"; do
  if [[ $DRY_RUN -eq 1 ]]; then
    echo "  [dry-run] would delete $ORG/$r"
  else
    echo "  deleting $ORG/$r ..."
    gh repo delete "$ORG/$r" --yes
  fi
done

echo
if [[ $DRY_RUN -eq 1 ]]; then
  echo "Dry run complete. Re-run with --yes to perform the deletions."
else
  echo "Done. Reference upstreams remain in Reference/Forked-Repositories.md."
fi
