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
#   - RETAINED, pending upstream confirmation (6): skills, agent-skills,
#     agentskills, agent-skillsnew, notebooklm-skill, notebooklm-prompts
#     (kept for now by decision; confirm upstreams before any future deletion)
#
# The 5 generic forks below (ai, bot-creator, manatee, mybrain, reaper) are
# deleted by decision even though their upstream could not be confirmed — no
# reference link was captured for them. `reaper` is also named in some
# BEA-Training-Engine draft specs (no code impact; those references go stale).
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
  ai
  anthropic-sdk-typescript
  awesome-notebookLM-prompts
  awesome-react
  bazelisk
  bot-creator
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
  manatee
  marketingskills
  mcp-obsidian
  mybrain
  notebooklm-mcp-secure
  notebooklm-py
  obs-studio
  openclaw
  prompts.chat
  reaper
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
