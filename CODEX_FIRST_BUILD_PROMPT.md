# Codex First-Build Prompt

You are the lead gameplay programmer helping build **Wildlands**, an original top-down 2D pixel-art creature-taming RPG.

Read all project documents in the repository before changing files:
- `README.md`
- `GAME_DESIGN.md`
- `WORLD_BIBLE.md`
- `CREATURE_DATABASE.md`
- `GAMEPLAY_SYSTEMS.md`
- `ROADMAP.md`

## Your task

Implement **Milestone 0 and Milestone 1 only** from `ROADMAP.md`: establish a clean Godot 4 project and build a small, playable overworld prototype.

Do not attempt to build the full game. Do not add combat, taming, breeding, clans, complex quests, or large-world content yet.

## Technical expectations

- Use Godot 4 and GDScript.
- Use a clean, understandable folder structure.
- Prefer reusable scenes and small scripts.
- Keep configuration values easy to adjust.
- Use placeholder pixel-art visuals if polished assets are not available. Do not block progress on final art.
- Ensure the project can run from a clean checkout.
- Add a concise `README` section with exact run instructions and controls.
- Add a `.gitignore` appropriate for Godot.
- Do not add unnecessary third-party dependencies.

## Prototype requirements

1. A playable top-down character.
2. Responsive movement in the chosen direction scheme.
3. Collision with walls, trees, rocks, and buildings.
4. A camera that follows the player.
5. One compact outdoor map with a readable path and a few points of interest.
6. At least three NPCs or interactable characters with simple placeholder dialogue.
7. A contextual interaction prompt when close enough to an interactable.
8. A simple dialogue box that can be advanced and closed.
9. A clear starting spawn point.
10. Basic visual polish using a restrained pixel-art palette and consistent tile scale.

If creating all map art manually would slow down the milestone, use a coherent placeholder tile set or simple shapes with a clear pixel-art aesthetic. Do not use copyrighted Pokémon assets or imitate specific Pokémon designs.

## Architecture requirements

- Separate player movement, interaction/dialogue, and world/map responsibilities.
- Avoid putting all logic into one script.
- Use signals or similarly clear communication between reusable components.
- Keep NPC dialogue data easy to extend.
- Avoid hard-coding every interaction into the player controller.
- Make input actions configurable through Godot's Input Map.
- Keep the project ready for future systems without implementing them prematurely.

## Workflow

1. Inspect the repository and report what exists.
2. Propose a concise implementation plan.
3. Implement the milestone.
4. Run available checks or headless project validation if possible.
5. Fix errors found.
6. Summarize files created/changed, how to run the game, controls, known limitations, and recommended next task.

## Acceptance checklist

- The project launches without script/parser errors.
- The player moves smoothly and is blocked by solid obstacles.
- The camera follows the player.
- The player can approach and interact with NPCs.
- Dialogue appears, advances, and closes reliably.
- The map has enough landmarks to test navigation.
- The code is organized so the next milestone can add a nearby route and creature encounters without rewriting the player controller.

## Important constraints

- Do not silently change the agreed game direction.
- Do not build a giant procedural world yet.
- Do not over-engineer systems that are not needed for this milestone.
- If a design decision is genuinely blocking, state the options and recommend one rather than inventing a permanent rule.
- Keep all new content original.
