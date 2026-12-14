# Priest Companion

Priest utilities, healing trackers and wand progression for World of Warcraft 1.12.1, developed for OctoWoW.

Browse wand acquisition paths, configure announcements and use focused floating windows for healing support. Optional client extensions improve individual modules; supported fallbacks remain available without them.

## Installation

1. Download the release or branch you want to use.
2. Place the addon in `Interface/AddOns/`.
3. Enable **Priest Companion** in the character-selection AddOns menu and enter the game.
4. Open `/priest options` and choose the modules you want to use.

Keep both supplied TOC files. ClassicAPI can select the corresponding integration manifest automatically. The addon does not install ClassicAPI, Nampower or SuperWoW for you.

## Getting started

Use `/priest` or `/pc` to open or close the addon. The minimap launcher also provides access to the addon and module controls.

**Options → General** introduces the sections and controls minimap visibility, locking and position reset. Configure announcements under **Announcer**, floating utilities under **Tools**, and inspect optional extensions under **Mods**.

Modules have separate Enable settings. Read each module's tooltips for its behavior and requirements; enabling an assistant does not start casting spells automatically.

## Features

| Section | What you can do |
| --- | --- |
| **Guides** | Browse wand progression and inspect acquisition sources, including quests, vendors and instances. Available map/source details depend on the reference data. |
| **Announcer** | Configure Fear Ward and Resurrection announcements, Low Mana/OOM warnings, and Aggro, Near Death and Death alerts. Channels and messages are configurable per module. |
| **Tools → Resurrection** | Find eligible dead group members and request a resurrection with an explicit click. Incoming-resurrection integrations help avoid duplicate casts when supported. |
| **Tools → Prayer** | Track Book of Prayer healing-spell families and mana-refund information on eligible characters. Supports compact/expanded views and optional auto-hide. |
| **Tools → Shield** | Track Power Word: Shield on yourself, including shields cast by other priests. Optional school-specific bars include wards and protection potions. |
| **Tools → Mana** | Select allowed mana consumables for manual use or optional automatic use when requesting a spell. |
| **Tools → Fear Ward** | Keep a preferred recipient, see buff/cooldown status, and cast on that player or yourself through the floating window. |
| **Mods** | Inspect client flavor, optional extensions and compatibility information. |

### Fear Ward Assistant

Enable it under **Tools → Fear Ward**. Its window supports these controls:

| Gesture | Action |
| --- | --- |
| **Left-click** | Cast Fear Ward on the preferred player. |
| **Right-click** | Cast on yourself without replacing the preferred player. |
| **Ctrl + left-click** | Remember your current friendly player target without casting. |
| **Ctrl + right-click** | Clear the preferred player without casting. |
| **Drag while unlocked, without Ctrl** | Move the window. Releasing a drag does not cast. |

The window is **yellow** without a preferred player, **green** when that player has Fear Ward, and **red** otherwise. Color indicates buff presence, not cooldown readiness. The tooltip provides more information when the recipient is unavailable or casting is blocked.

An existing Fear Ward blocks this assistant's cast. The assistant retains the preferred player's identity rather than following whichever player occupies an old group slot. If that player cannot be resolved, it waits for them to become available.

Visibility filters are optional:

- Show only in **Zul'Gurub, Onyxia's Lair and Naxxramas**.
- Show only in a **party or raid**.
- Show only **in combat**.

All checked filters must be satisfied together, and the module must remain enabled. These options only control window visibility; casts always require a click. Target, position and size preferences are preserved while hidden.

### Floating window size

Book of Prayer defines the shared window dimensions: **118 × 112** in compact mode and **212 × 130** in expanded mode where supported. Its saved per-character scale is shared with the other utility windows.

Auto Mana and Fear Ward follow the compact scale; Resurrection uses the scale of its selected mode. Window size controls adjust **40%–120%** in **5% steps**. Changing the shared compact size also changes the other compact windows. Expanded scale remains separate, and saved positions are retained.

Absorption bars keep their horizontal bar layout.

### Auto Mana

Use the floating consumable window for manual activation. Enable automatic use separately if desired: it checks an eligible spell request, rather than consuming merely because mana falls while idle.

Choose an automatic trigger:

- **Missing mana:** select a permitted item when the mana deficit meets that item's restoration requirement.
- **Insufficient spell mana:** select a permitted item when there is not enough mana to cast the requested spell, even if some restoration could be wasted.

The first eligible ready item in the configured priority is selected. Permissions, cooldowns, combat restrictions and minimum group size still apply. Manual clicks ignore the automatic trigger but respect the module's other restrictions. The window shows the next manual item, estimated mana gain and cooldown state.

Optional **Nampower spell continuation** is experimental: it waits for sufficient mana and queues the original request when possible. Three seconds is the maximum mana wait, not a fixed delay. Without continuation, consuming an item can require pressing the spell again.

### Shield estimates and death diagnostics

Absorption values are estimates. Talents, equipment, potion rolls and server changes can alter actual capacity. A shield already active at reload may have an unknown remaining amount. Overlapping eligible absorbs can prevent reliable attribution; the tracker displays an unknown value rather than assigning the same absorption to multiple shields.

When supported by ClassicAPI, optional **Death recap (local)** under the Aggro Announcer prints up to five recent hits in local chat. It does not send the recap to group channels. Only records retained by the client's combat log are available.

## Commands

Both `/priest` and `/pc` accept these commands:

| Command | Action |
| --- | --- |
| `/priest` | Open or close the addon. |
| `/priest options` | Open Options → General. |
| `/priest help` | Show command help. |
| `/pc res status` | List eligible resurrection candidates. |
| `/pc res` | Request one resurrection through the enabled assistant. |

## Optional integrations

- **ClassicAPI:** adds supported aura, spell, cooldown, incoming-resurrection, event and diagnostic APIs. Features check individual capabilities instead of requiring every API to exist.
- **Nampower:** supplies supported spell/combat events and the optional Auto Mana continuation path. Shield combat-event support requires the appropriate version (4.5+).
- **SuperWoW:** supplies supported alternate events and fallback functionality. Some text-log paths depend on English client messages.

Availability and accuracy vary by module and client. Check **Mods** and the module's options for the current provider and relevant limitations. Installing every extension is not required.

## Development status and feedback

The current version is **0.6.0**. See [CHANGELOG.md](CHANGELOG.md) for version history and [ROADMAP.md](ROADMAP.md) for outstanding validation. Local syntax and simulated API checks do not replace testing in the game.

For bug reports, include your addon version/branch, client language, enabled extensions and versions, affected module, steps to reproduce, and any Lua error or chat message. For window/input issues, include the mouse button/modifiers and whether the window was locked.
