# AI Slop - build log

Chaotic brain-rot physics party arena for Roblox: grab floating neon slop pieces, throw them at other players, and try to knock everyone off the arena.

## 2027-01-02 - Grab/throw tool and cleaner piece lifecycle

**What's new:** A client Tool script fires grabs and throws, the server only lets players grab unanchored `SlopPiece` parts, pieces are released when a player leaves, and old or fallen pieces despawn on a timer.

**How we got here:** Three `lane:freebuff` issues added and fixed Luau scripts under `scripts/`. No Luau tooling or Roblox Studio run was available in the workspace, so the changes were checked by reading the code.

**Interesting facts:** The repo now has three scripts: grab/throw server logic, the client grab/throw tool, and the piece spawner.

**Hook:** Grab the slop. Throw the slop. Try to stay on the arena.
