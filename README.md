# TPC Global Ecosystem

## Purpose

This repository is **not** documentation for code.

It is the **single source of truth** for how TPC Global is organized and how every product, system, and repository fits into the ecosystem.

It should answer:

- What problem does this solve?
- Where does it fit in the creator ecosystem?
- What product does it belong to?
- How is it implemented?

## Core Architecture

TPC Global has two branches.

```
TPC Global
│
├── Technology / Systems
│
└── People
```

### Technology / Systems

Technology is **not** organized by products.

It is organized by **creator-goal affinity** (creator lifecycle).

The creator goal comes first. Products exist within those creator goals. Repositories implement the products.

The hierarchy is:

```
Creator Goal
      ↓
   Product
      ↓
   System
      ↓
 Repository
```

#### Creator Lifecycle

Current creator-goal affinities:

- **Grow Your Audience**
- **Earn More Money**
- **Build a Trusted Community**
- **Internal Enablement**

Examples:

| Creator Goal | Products |
| --- | --- |
| Grow Your Audience | LiveIQ · BEA Training Engine · BEA Battle Manager |
| Earn More Money | MatchIQ |
| Build a Trusted Community | Social Verify · Birthday Bot |
| Internal Enablement | Recruitment · Event Graphics · OBS Tools · Overlay Tools |

### People

The People branch contains the **human side** of the ecosystem.

Currently:

- **Bold Evolution Agency**

This documents services such as:

- Creator Network
- Creator Management
- Creator Education
- Brand Partnerships
- Business Development

Technology exists to enable the People branch where appropriate.

## Repository Structure

```
TPC-Global-Ecosystem
│
├── README.md
│
├── Creator-Lifecycle
│   ├── README.md
│   │
│   ├── Grow-Your-Audience
│   │   ├── LiveIQ.md
│   │   ├── BEA-Training-Engine.md
│   │   └── BEA-Battle-Manager.md
│   │
│   ├── Earn-More-Money
│   │   └── MatchIQ.md
│   │
│   ├── Build-a-Trusted-Community
│   │   ├── Social-Verify.md
│   │   └── Birthday-Bot.md
│   │
│   └── Internal-Enablement
│       ├── Recruitment.md
│       ├── Event-Graphics.md
│       ├── OBS-Tools.md
│       └── Overlay-Tools.md
│
├── People
│   ├── README.md
│   └── Bold-Evolution-Agency.md
│
└── Reference
    └── Forked-Repositories.md
```

## In Work

A status view of work that is actively being built but not yet shipped. This is **not** a third branch — it's a lens over the ecosystem. Every item maps to a creator goal and a product; while a product placement is still being decided it is marked _(provisional)_, and it graduates out of this section (its row is removed) once it ships.

| Item | Product | Creator Goal | Repository | Status |
| --- | --- | --- | --- | --- |
| toklytics Discord bot | [LiveIQ](./Creator-Lifecycle/Grow-Your-Audience/LiveIQ.md) | Grow Your Audience | [`toklytics`](https://github.com/BEA-BOLD-EVOLUTION/toklytics) _(private)_ | In progress |
| BEA Live Guide | BEA Training Engine _or_ LiveIQ _(provisional)_ | Grow Your Audience | [`BEA-Live-Guide`](https://github.com/BEA-BOLD-EVOLUTION/BEA-Live-Guide) _(public)_ | In progress |
| LMS (Learning Management) | BEA Training Engine _(provisional)_ | Grow Your Audience | [`LMS`](https://github.com/BEA-BOLD-EVOLUTION/LMS) _(public)_ | In progress |
| TikTok User Names | Social Verify _(provisional)_ | Build a Trusted Community | [`TikTok-User-Names`](https://github.com/BEA-BOLD-EVOLUTION/TikTok-User-Names) _(private)_ | In progress |

New in-progress work is added here when it starts and removed when it ships. Once a _(provisional)_ product placement is confirmed, the repo is also linked from that product's own doc. Do not add speculative future work — only things actually being built.

## Guiding Principles

- Organize technology by creator-goal affinity, not by products.
- Products exist within creator-goal categories.
- Repositories are implementation details.
- A product may have multiple repositories.
- A repository should never define the architecture.
- New products are added when a real need emerges.
- Do not create placeholders for speculative future work.

## Why This Exists

This repository becomes the canonical reference for:

- Product planning
- Repository organization
- Documentation
- System architecture
- AI context
- Future team members

Every repository in GitHub should ultimately point back to this ecosystem rather than trying to explain the entire company itself.

## Reference

- [Forked Repositories](./Reference/Forked-Repositories.md) — catalog of external forks mirrored into the org, each with a pointer to its upstream original so the org copies can be safely deleted.
