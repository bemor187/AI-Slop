# AI Slop

Chaotic brain-rot physics party arena for Roblox.

Grab floating neon “slop” pieces, throw them at other players, and try to knock everyone off the arena. Short rounds, maximum chaos, still playable.

## Goal
Ship a polished, fun-to-watch MVP by early February 2026 using Roblox Studio + MCP + Claude Code / Cursor with minimal manual work.

## Quick Start
1. Open Roblox Studio → Team / FFA Arena template.
2. Enable the Studio MCP server (Assistant → … → Manage MCP Servers).
3. Connect Claude Code or Cursor via Quick connect.
4. Give the agent the design in `docs/GDD.md` and the starter scripts in `scripts/`.
5. Iterate by playtesting and giving short feedback.

## Repo Structure
- `docs/` — Game design, setup guides, balance notes
- `scripts/` — Starter Luau (grab/throw, spawner, scoring)
- `assets/` — Placeholder for free Toolbox / generated models (mostly live in Studio)

## Grab/Throw Tool setup
1. Add a **Tool** named `SlopGrabber` to `StarterPack`.
2. Set the Tool's `RequiresHandle` property to `false`.
3. Put `scripts/GrabThrowTool.client.luau` (a LocalScript) inside the Tool.
4. Play in Studio: click a `SlopPiece` to grab it, click again to throw it.

## Status
Active development. Target public release: February 2026.
