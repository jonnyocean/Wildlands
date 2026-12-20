# Creature Database — Wildlands

## Content schema proposal

Creature content should be stored as data, not hard-coded into battle or encounter logic. In Godot, consider custom Resources for editor-friendly authoring, with JSON only where it provides a clear benefit such as import/export or external tooling.

Each species should eventually define:
- `id`: stable unique identifier
- `display_name`
- `description`
- `affinities`
- `base_stats`
- `growth_profile`
- `temperament_pool`
- `habitats`
- `active_times`
- `weather_preferences`
- `rarity`
- `taming_profile`
- `abilities`
- `evolution_paths`
- `sprite_or_scene_reference`

## Initial stat model

Suggested combat attributes:
- HP
- Attack
- Defense
- Speed
- Focus

Suggested non-combat attributes:
- Trust / bond
- Temperament
- Potential (optional; carefully balance to avoid making creatures feel like lottery rolls)

Do not make Loyalty a battle stat by default. Treat bond as a relationship mechanic that may unlock behavior, commands, or small bonuses.

## Starter roster target

For the first playable prototype, create only 3–5 original species:
1. A common, approachable creature for the first route.
2. A defensive creature with a different combat role.
3. A quick creature with a distinct movement or battle identity.
4. An uncommon creature to demonstrate rarity.
5. An optional species with a special encounter condition.

Names and final designs are intentionally not locked yet.

## Creature design checklist

For every new species, answer:
- What is its silhouette?
- What makes it recognizable at small sprite size?
- What habitat does it belong to?
- What does it eat or interact with?
- Is it social, solitary, territorial, curious, or elusive?
- How does it react to the player?
- What makes taming it interesting?
- What role does it play in battle?
- Does it evolve? If so, why and how?
- What gameplay purpose does it serve beyond filling the bestiary?

## Balance principles

- Avoid direct stat inflation as the only way to make rare creatures valuable.
- Give species meaningful strengths, weaknesses, and utility.
- Ensure early creatures remain useful with training or specialized roles.
- Make rarity exciting without making progression depend on extreme luck.
- Keep creature data separate from the code that interprets it.
