# Dungeon Journal for Raven

Addon: `ForeverDungeonJournal` · Interface **11402** · Version **3.0.2-raven** · Slash **`/dj`**

## About

Boss, loot, and quest journal for Classic + **RavenCraft** content (port of ForeverDungeonJournal 3.0.0). Includes dungeon/raid home covers, quest chains, and **raid attunement** pages (MC, Onyxia, BWL, Naxx, Tower of Karazhan, Emerald Sanctum).

Attune progress on Forever custom quest IDs (40xxx) uses turn-in persistence and chain inference when `IsQuestFlaggedCompleted` does not report completion on this client.

## Status — not a final release

This is **not a finished, bug-free product**. Quest data, maps, and attunement chains may still have gaps or Raven-specific quirks.

## Bugs / feedback

If you find a problem, open an **Issue** in this repository:

- addon TOC version and client build;
- dungeon / attune page and quest ID if known;
- steps to reproduce;
- Lua errors / screenshots if available.

## Install

Copy the `ForeverDungeonJournal` folder into `_classic_era_\Interface\AddOns`, then `/reload`. Open with `/dj`.
