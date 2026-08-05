# LiveIQ

**Creator Goal:** Grow Your Audience
**Product:** LiveIQ

## What problem does this solve?

Creators go live without a clear picture of what actually drives audience growth. LiveIQ turns raw live-stream performance data into insight — surfacing what's working, what isn't, and where the growth opportunities are.

## Where does it fit in the creator ecosystem?

LiveIQ sits at the top of the funnel under **Grow Your Audience**. It is the analytics and intelligence layer for live performance, giving creators and managers the data they need to make better decisions about their live strategy.

## What product does it belong to?

LiveIQ is a product in its own right within the Grow Your Audience creator goal.

## How is it implemented?

LiveIQ is implemented as a data ingestion and analytics system. It pulls creator live-performance data (e.g. TikTok LIVE Backstage exports), stores it in a structured database, and presents performance, traffic-source, and roster insights.

### Systems

- Data ingestion (Backstage exports — US/CA and UK regions)
- Analytics database (Supabase)
- Reporting / insight surface
- Discord delivery bot (in progress)

### Repositories

- [`Toklytics-LiveIQ`](https://github.com/BEA-BOLD-EVOLUTION/Toklytics-LiveIQ) — primary implementation _(private)_
- [`toklytics`](https://github.com/BEA-BOLD-EVOLUTION/toklytics) — Discord bot surfacing LiveIQ analytics into Discord _(private, in progress)_

> A repository should never define the architecture. This document is the source of truth; repositories are implementation details.
