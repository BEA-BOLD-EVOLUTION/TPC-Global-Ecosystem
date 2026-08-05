# External Forked Repositories — Reference

These repositories are **forks of external/upstream projects** that were mirrored into the `BEA-BOLD-EVOLUTION` org. They are **not** part of the TPC Global product architecture — they carry no unique BEA history and exist only as copies of someone else's work.

This catalog preserves a pointer to each fork's **upstream original** so the org copies can be safely deleted without losing track of where they came from.

## How to use this

1. This file is the surviving reference — keep it in the ecosystem repo.
2. Delete each fork from GitHub: repo → **Settings** → bottom → **Delete this repository** (or `gh repo delete BEA-BOLD-EVOLUTION/<name> --yes` locally).
3. After deletion the `BEA-BOLD-EVOLUTION/<name>` URL will 404 — always use the **upstream** link below, never the old fork URL.

> **Before deleting any fork you actually worked in,** check it for commits you made on top of the upstream (`git log upstream/main..HEAD`). A plain mirror is safe to delete; a fork you added unique work to is not.

## ⚠️ Impact check — forks referenced by active repos

A code search across the org found that **six forks are referenced by developed repos**. Deleting these will break a setup script, a submodule, or documented "custom library" infrastructure. **Update or vendor the reference first, then delete.** The remaining forks in this catalog had no references anywhere in the org's code and are safe to delete.

| Fork | Referenced by | How it's used | Before deleting |
| --- | --- | --- | --- |
| `training-video-generator` | `BEA-Training-Engine` | `bea-training-engine-spike/setup.sh` clones it at setup | Repoint the clone to the upstream (`3thirty3gitter/training-video-generator`) or vendor it |
| `reaper` | `BEA-Training-Engine` | Security-audit spec adds it as a git submodule (`tools/reaper`) | Repoint the submodule URL, or drop it if the spec isn't implemented |
| `full_web_converter_To_flutter_App` | `BEA-Training-Engine` | KLING mobile-wrapper spec names it "tooling lead (forked)" | Repoint to upstream (`MrBeboApp/…`) before relying on it |
| `gotiktoklive` | `Toklytics-LiveIQ` | Documented custom fork library (competitive-intelligence) | Confirm no deploy/infra pulls this fork; repoint or vendor |
| `TikTok-Live-Connector` | `Toklytics-LiveIQ` | Documented custom fork library | Confirm no deploy/infra pulls this fork; repoint or vendor |
| `TikTokLiveJava` | `Toklytics-LiveIQ` | Documented custom fork library | Confirm no deploy/infra pulls this fork; repoint or vendor |

> These references live in a setup script, spec docs, and source-code comments — **not** in `package.json` / `go.mod` / `requirements.txt` / `.gitmodules` (no live package-manager dependency on any fork was found). So the break is at clone/setup/deploy time, not at `npm install`. The Toklytics-LiveIQ TikTok libraries are described as **BEA-enhanced forks**, so deleting them also loses those enhancements unless the fork is preserved elsewhere.
>
> _Caveat:_ code search covers indexed default branches of accessible repos. References on non-default branches, in unindexed repos, or built dynamically at runtime may not appear — spot-check the two consumers (`BEA-Training-Engine`, `Toklytics-LiveIQ`) before deleting their forks.

> **Confidence note:** Upstreams are identified **by name**. The fork's exact `parent` field was not read from the GitHub API (that would require attaching write credentials to every fork), so for a plain mirror this is the upstream, but it is not `parent`-confirmed. Every upstream in the **Identified** table below was checked via the GitHub API to confirm a repo of that name **exists under the named owner**. Rows in **Needs confirmation** could not be resolved to a single upstream — confirm them before relying on the link.

## Identified upstreams

| Org fork | Upstream original |
| --- | --- |
| `12-factor-agents` | https://github.com/humanlayer/12-factor-agents |
| `Agent-Skills-for-Context-Engineering` | https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering |
| `anthropic-sdk-typescript` | https://github.com/anthropics/anthropic-sdk-typescript |
| `awesome-notebookLM-prompts` | https://github.com/serenakeyitan/awesome-notebookLM-prompts |
| `awesome-react` | https://github.com/enaqx/awesome-react |
| `bazelisk` | https://github.com/bazelbuild/bazelisk |
| `casterlabs-ui` | https://github.com/Casterlabs/casterlabs-ui |
| `claude-code` | https://github.com/anthropics/claude-code |
| `claude-cookbooks` | https://github.com/anthropics/claude-cookbooks |
| `claude-plugins-official` | https://github.com/anthropics/claude-plugins-official |
| `CloakBrowser` | https://github.com/CloakHQ/CloakBrowser |
| `CopyTikFinity-Overlay-Editor` | https://github.com/BadWise/TikFinity-Overlay-Editor |
| `darwinkit` | https://github.com/progrium/darwinkit |
| `discord-api-docs` | https://github.com/discord/discord-api-docs |
| `electron` | https://github.com/electron/electron |
| `Euler-Connect` | https://github.com/EulerStream/Euler-Connect |
| `Euler-WebSocket-SDK` | https://github.com/EulerStream/Euler-WebSocket-SDK |
| `examples-next-prisma-starter` | https://github.com/trpc/examples-next-prisma-starter |
| `faceswap` | https://github.com/deepfakes/faceswap |
| `full_web_converter_To_flutter_App` | https://github.com/MrBeboApp/full_web_converter_To_flutter_App |
| `getting-started-activity` | https://github.com/discord/getting-started-activity |
| `gotiktoklive` | https://github.com/steampoweredtaco/gotiktoklive |
| `Local-NotebookLM` | https://github.com/Goekdeniz-Guelmez/Local-NotebookLM |
| `marketingskills` | https://github.com/coreyhaines31/marketingskills |
| `mcp-obsidian` | https://github.com/MarkusPfundstein/mcp-obsidian |
| `notebooklm-mcp-secure` | https://github.com/Pantheon-Security/notebooklm-mcp-secure |
| `notebooklm-py` | https://github.com/teng-lin/notebooklm-py |
| `obs-studio` | https://github.com/obsproject/obs-studio |
| `openclaw` | https://github.com/openclaw/openclaw |
| `prompts.chat` | https://github.com/f/prompts.chat |
| `Scrapegraph-ai` | https://github.com/ScrapeGraphAI/Scrapegraph-ai |
| `stripe-node` | https://github.com/stripe/stripe-node |
| `tailwindcss` | https://github.com/tailwindlabs/tailwindcss |
| `TikTok-Chat-Reader` | https://github.com/zerodytrash/TikTok-Chat-Reader |
| `TikTok-Live-Api` | https://github.com/EulerStream/TikTok-Live-Api |
| `TikTok-Live-Connector` | https://github.com/zerodytrash/TikTok-Live-Connector |
| `tiktok-business-api-sdk` | https://github.com/tiktok/tiktok-business-api-sdk |
| `tiktok-webcast-protobuf` | https://github.com/isaackogan/TikTok-Webcast-Protobuf |
| `TikTokLiveJava` | https://github.com/jwdeveloper/TikTokLiveJava |
| `training-video-generator` | https://github.com/3thirty3gitter/training-video-generator |
| `update.electronjs.org` | https://github.com/electron/update.electronjs.org |

## Needs confirmation

Names that map to more than one plausible upstream, or that are too generic to attribute. A strong candidate is given where one exists — please confirm the exact owner/repo (the fork's `parent` on GitHub is the definitive answer).

| Org fork | Best candidate / note |
| --- | --- |
| `skills` | Likely [`anthropics/skills`](https://github.com/anthropics/skills) (canonical "Agent Skills", ~166k★) — but "skills" is generic. Confirm. |
| `agent-skills` | Likely [`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills) (top match, ~82k★) — but many "agent-skills" repos exist (vercel-labs, VoltAgent, …). Confirm. |
| `agentskills` | Possibly `agentskills/agentskills` (single-word namesake) — not independently verified. Confirm. |
| `agent-skillsnew` | The "…new" suffix implies a rename; base upstream is one of the ambiguous agent-skills repos above. Confirm. |
| `notebooklm-skill` | Two strong candidates: [`PleasePrompto/notebooklm-skill`](https://github.com/PleasePrompto/notebooklm-skill) (~7.5k★) or [`claude-world/notebooklm-skill`](https://github.com/claude-world/notebooklm-skill) (~406★). Confirm which. |
| `notebooklm-prompts` | Possibly [`GMartin-Data/notebooklm-prompts`](https://github.com/GMartin-Data/notebooklm-prompts) (~165★) — several similarly named repos exist. Confirm. |
| `ai` | Too generic — thousands of repos named "ai" (e.g. `vercel/ai`); no way to attribute. Confirm. |
| `mybrain` | Generic name, no dominant/contextual match. Confirm. |
| `bot-creator` | Generic name, no dominant/contextual match. Confirm. |
| `reaper` | Many unrelated namesakes (security tools, DAW plugins). Confirm. |
| `manatee` | Many unrelated namesakes (Postgres HA, JSON libs). Confirm. |

## Notes

- This list reflects forks in the org as of 2026-08-05. Repos GitHub marks as forks only.
- Archived non-fork duplicates (e.g. `toklytics_full_pkg_v2`, `toklytics-matchiq.1`, `BEA_Creator_Portal`, `AgencyReport`) are **not** included here — they may hold unique history, so review them separately before any deletion.
