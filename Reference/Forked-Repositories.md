# External Forked Repositories — Reference

These repositories are **forks of external/upstream projects** that were mirrored into the `BEA-BOLD-EVOLUTION` org. They are **not** part of the TPC Global product architecture — they carry no unique BEA history and exist only as copies of someone else's work.

This catalog preserves a pointer to each fork's **upstream original** so the org copies can be safely deleted without losing track of where they came from.

## How to use this

1. This file is the surviving reference — keep it in the ecosystem repo.
2. Delete each fork from GitHub: repo → **Settings** → bottom → **Delete this repository** (or `gh repo delete BEA-BOLD-EVOLUTION/<name> --yes` locally).
3. After deletion the `BEA-BOLD-EVOLUTION/<name>` URL will 404 — always use the **upstream** link below, never the old fork URL.

> **Before deleting any fork you actually worked in,** check it for commits you made on top of the upstream (`git log upstream/main..HEAD`). A plain mirror is safe to delete; a fork you added unique work to is not.

> ⚠️ **Confidence note:** Per the chosen approach, upstreams below are identified from knowledge, **not** GitHub-API-verified. Rows in the **Needs confirmation** table are ones I could not confidently place — please confirm or correct them before relying on the link.

## Identified upstreams

| Org fork | Upstream original |
| --- | --- |
| `anthropic-sdk-typescript` | https://github.com/anthropics/anthropic-sdk-typescript |
| `claude-code` | https://github.com/anthropics/claude-code |
| `claude-cookbooks` | https://github.com/anthropics/claude-cookbooks |
| `awesome-react` | https://github.com/enaqx/awesome-react |
| `bazelisk` | https://github.com/bazelbuild/bazelisk |
| `casterlabs-ui` | https://github.com/Casterlabs/casterlabs-ui |
| `darwinkit` | https://github.com/progrium/darwinkit |
| `discord-api-docs` | https://github.com/discord/discord-api-docs |
| `getting-started-activity` | https://github.com/discord/getting-started-activity |
| `electron` | https://github.com/electron/electron |
| `update.electronjs.org` | https://github.com/electron/update.electronjs.org |
| `examples-next-prisma-starter` | https://github.com/trpc/examples-next-prisma-starter |
| `faceswap` | https://github.com/deepfakes/faceswap |
| `12-factor-agents` | https://github.com/humanlayer/12-factor-agents |
| `mcp-obsidian` | https://github.com/MarkusPfundstein/mcp-obsidian |
| `obs-studio` | https://github.com/obsproject/obs-studio |
| `Scrapegraph-ai` | https://github.com/ScrapeGraphAI/Scrapegraph-ai |
| `stripe-node` | https://github.com/stripe/stripe-node |
| `tailwindcss` | https://github.com/tailwindlabs/tailwindcss |
| `tiktok-business-api-sdk` | https://github.com/tiktok/tiktok-business-api-sdk |
| `TikTok-Live-Connector` | https://github.com/zerodytrash/TikTok-Live-Connector |
| `TikTok-Chat-Reader` | https://github.com/zerodytrash/TikTok-Chat-Reader |
| `TikTokLiveJava` | https://github.com/jwdeveloper/TikTokLiveJava |
| `gotiktoklive` | https://github.com/Davincible/gotiktoklive |
| `Euler-WebSocket-SDK` | https://github.com/EulerStream/Euler-WebSocket-SDK |
| `Euler-Connect` | https://github.com/EulerStream/Euler-Connect |
| `openclaw` | https://github.com/openclaw/openclaw |

## Needs confirmation

Generic or ambiguous names I could not confidently trace to a single upstream. Best guesses are noted; please verify the exact owner/repo.

| Org fork | Best guess / note |
| --- | --- |
| `ai` | Ambiguous — possibly `vercel/ai`. Confirm. |
| `skills` | Possibly `anthropics/skills`. Confirm. |
| `agent-skills` | An "agent skills" fork — owner unknown. Confirm. |
| `agentskills` | An "agent skills" fork — owner unknown. Confirm. |
| `agent-skillsnew` | An "agent skills" fork — owner unknown. Confirm. |
| `Agent-Skills-for-Context-Engineering` | Owner unknown. Confirm. |
| `marketingskills` | Owner unknown. Confirm. |
| `notebooklm-skill` | NotebookLM-related fork — owner unknown. Confirm. |
| `notebooklm-mcp-secure` | NotebookLM-related fork — owner unknown. Confirm. |
| `notebooklm-py` | NotebookLM-related fork — owner unknown. Confirm. |
| `notebooklm-prompts` | NotebookLM-related fork — owner unknown. Confirm. |
| `awesome-notebookLM-prompts` | NotebookLM-related fork — owner unknown. Confirm. |
| `Local-NotebookLM` | NotebookLM-related fork — owner unknown. Confirm. |
| `prompts.chat` | Possibly `f/awesome-chatgpt-prompts` (site: prompts.chat). Confirm. |
| `claude-plugins-official` | Anthropic-related plugin fork — exact repo unknown. Confirm. |
| `CopyTikFinity-Overlay-Editor` | TikFinity overlay-editor fork — owner unknown. Confirm. |
| `TikTok-Live-Api` | TikTok live API fork — possibly EulerStream. Confirm. |
| `tiktok-webcast-protobuf` | TikTok webcast protobuf fork — owner unknown. Confirm. |
| `CloakBrowser` | Owner unknown. Confirm. |
| `mybrain` | Generic name — owner unknown. Confirm. |
| `training-video-generator` | Generic name — owner unknown. Confirm. |
| `bot-creator` | Generic name — owner unknown. Confirm. |
| `reaper` | Generic name — owner unknown. Confirm. |
| `manatee` | Generic name — owner unknown. Confirm. |
| `full_web_converter_To_flutter_App` | Generic name — owner unknown. Confirm. |

## Notes

- This list reflects forks in the org as of 2026-08-05. Repos GitHub marks as forks only.
- Archived non-fork duplicates (e.g. `toklytics_full_pkg_v2`, `toklytics-matchiq.1`, `BEA_Creator_Portal`, `AgencyReport`) are **not** included here — they may hold unique history, so review them separately before any deletion.
