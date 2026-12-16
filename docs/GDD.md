# AI Slop — Game Design Document (MVP)

## Core Fantasy
You are trapped in a floating neon brain-rot arena. Everything is colorful, bouncy, and slightly cursed. Grab random floating objects and yeet them at other players before they yeet you.

## Core Loop (60–90 second rounds)
1. Spawn on a bright arena with a few other players (target 8–16).
2. Grab nearby unanchored “slop pieces” (cubes, spheres, weird shapes).
3. Throw them with strong physics impulse.
4. Knock other players off the edge or into the void for points.
5. Last player standing or highest score wins. Instant next round.

## Rules for Chaos That Stays Playable
- Grab range: ~12 studs
- Grab cooldown: 1 second
- Max concurrent slop pieces: 40
- Players have light knockback resistance so they aren’t instantly launched into space
- Soft visual / mild push warning near arena edges
- Pieces have low density so they bounce and fly satisfyingly

## Aesthetic (Brain Rot)
- Ultra-saturated neon colors
- Random materials (Neon, Plastic, ForceField, etc.)
- Glitchy particle bursts on impacts
- Silly / meme-y piece names and occasional sound effects
- Floating, slightly unstable arena feel

## MVP Scope (Ship by early Feb)
- Working grab/throw tool
- Continuous piece spawner
- Basic scoring + round system (reuse FFA template)
- Simple bots so empty servers feel alive
- 2–3 cosmetic game passes ready
- One polished arena map

## Later (Post-MVP)
- Multiple maps
- More piece types / rare mutations
- Emotes / taunts
- Spectator mode highlights
