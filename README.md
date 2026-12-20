# Wildlands — Codex Starter Package

This is the initial design and implementation brief for **Wildlands**, a top-down, modern pixel-art, open-world creature-taming RPG.

## Current project decisions

- **Genre:** Open-world creature-collecting / taming RPG
- **Visual direction:** Modern, detailed pixel art; top-down 2D
- **World structure:** Large, explorable world with multiple regions, villages, wilderness zones, ruins, and hidden areas
- **Creatures:** Encounter, befriend/tame, train, battle, breed, and evolve
- **Progression:** Eight major clans with leaders who serve as major progression challenges
- **Combat:** Turn-based, strategic battles
- **Target platforms:** Eventually PC, browser, and mobile
- **First development target:** PC
- **Proposed engine:** Godot 4 with GDScript
- **World identity:** Original fantasy universe (working direction; lore and naming remain open for iteration)

## How to use this package

1. Create a new Git repository named `wildlands` (or another name you prefer).
2. Open the repository in Codex.
3. Add these documents to the repository root.
4. Give Codex the prompt in `CODEX_FIRST_BUILD_PROMPT.md`.
5. Ask Codex to inspect the repository and implement only the first milestone.

Do not ask Codex to build the entire game in one pass. Build a stable vertical slice, test it, then expand.

## Important scope rule

The long-term vision is ambitious, but the first playable build should be deliberately small:
- One playable character
- One compact outdoor map
- One small village
- A few NPCs
- A handful of creature species
- One basic wild encounter and taming flow
- A simple battle prototype only after movement and encounters are stable

The architecture should support expansion, but the first milestone should remain achievable.


## Running the playable prototype

1. Install **Godot 4.3 or newer** (standard build; no add-ons required).
2. Clone or download this repository.
3. In Godot Project Manager, choose **Import** and select the repository's `project.godot`.
4. Open the project and press **F6** only if you want to run the current scene; use **F5** (Run Project) to launch the overworld.

### Controls

- **WASD** or **Arrow keys** — move in eight directions.
- **E** or **Space** — talk to a nearby character / advance dialogue.
- **Esc** — close dialogue.

The prototype starts directly in a small outdoor clearing in Verdant Vale. It uses original placeholder shapes and a restrained palette; no external art or plugins are required.

### Current scope

This build implements Milestones 0–1 only: project setup, player movement and collision, camera follow, a compact outdoor map, three NPCs, contextual interaction, and a basic dialogue panel. Creature encounters, taming, combat, quests, saving, and map transitions are intentionally not included yet.
