# Game Design Document — Wildlands

## 1. High concept

Wildlands is a top-down, modern pixel-art RPG set in an original fantasy world where people and extraordinary creatures coexist. The player explores a vast world, discovers creatures, earns their trust, trains a team, competes in arenas, and uncovers the history and conflicts of powerful clans.

The game should emphasize **exploration, discovery, creature relationships, and adventure**, not battles alone.

## 2. Design pillars

1. **A world worth exploring:** Distinct regions, hidden paths, secrets, environmental storytelling, and meaningful settlements.
2. **Creatures with lives of their own:** Wildlife should feel like part of an ecosystem, not stationary collectibles.
3. **Relationships matter:** Taming, loyalty, personality, and training should influence how creatures behave and perform.
4. **Strategic battles:** Elemental affinities, team composition, status effects, terrain, and tactical choices create depth.
5. **Progression through discovery:** Clan challenges, exploration milestones, quests, and creature abilities open new opportunities.
6. **Expandable foundations:** Data-driven content and modular systems should make it practical to add many creatures, maps, quests, and features.

## 3. Core gameplay loop

Explore a region → discover wildlife, people, resources, and secrets → encounter or befriend creatures → build and train a team → complete quests and challenges → earn reputation and access → explore more dangerous or remote places.

## 4. Player fantasy and role

The player begins as a novice wanderer with a modest connection to the world's creatures. They gradually become a recognized explorer and tamer. The player should not be forced into a single identity: later systems may support different play styles such as explorer, researcher, arena competitor, crafter, or trusted clan ally.

## 5. World structure

The long-term world is a large open world made of interconnected regions. The initial world map and region names are placeholders and can be revised.

| Working region | Environment | Possible identity / gameplay |
|---|---|---|
| Verdant Vale | Forests and grasslands | Early-game exploration, approachable wildlife |
| Frostfall | Snowfields and mountains | Cold-weather survival themes, ice-affinity creatures |
| Emberlands | Volcanic slopes and ash plains | Heat, caves, fire-affinity creatures |
| Tidewater | Coast, wetlands, islands | Water travel and aquatic wildlife |
| Shadowfen | Marshes and dark woodland | Rare nocturnal species and dangerous terrain |
| Sunscar | Desert, mesas, canyons | Ancient ruins and resource routes |
| Celestial Reach | High plateaus and mysterious ruins | Late-game mysteries and rare encounters |

These are placeholders, not locked canon. Each region should have multiple points of interest, settlements, wilderness routes, and optional secrets.

## 6. Settlements

Villages and towns should have functional identities, not just act as healing stops. Potential facilities include:
- General shop and specialist merchants
- Creature care / recovery station
- Researcher or bestiary archive
- Taming or training mentor
- Crafting and equipment workshops
- Breeding and habitat facilities (later milestone)
- Clan hall or arena (where appropriate)
- Quest-giving NPCs and local storylines
- Inns, homes, and social spaces

The first village should be small and readable, with a clear central route and a few enterable or interactable points.

## 7. Clans and progression

The long-term structure includes eight major clans. Each has a leader who serves as a major challenge, similar in progression function to a gym leader, but with original lore, trials, values, and battle strategies.

| Working clan | Affinity / specialty | Gameplay identity |
|---|---|---|
| Ironroot | Earth | Resilience, defense, endurance |
| Ashborne | Fire | Aggression, pressure, risk |
| Stormveil | Lightning | Speed, tempo, precision |
| Frostguard | Ice | Control, patience, disruption |
| Tidecallers | Water | Adaptability, recovery |
| Thornweave | Nature | Growth, synergy, attrition |
| Nightfall | Shadow | Deception, status, ambush |
| Dawnkeepers | Light | Support, protection, restoration |

Clans should not be reduced to one creature type. Their specialties are strategic themes, and their members may use varied teams. Clan relationships, alliances, rivalries, and moral differences can create optional story paths.

Defeating or earning recognition from clan leaders can unlock travel permissions, regional access, story chapters, and advanced arena opportunities. Avoid a strictly linear order if the world design can support multiple routes.

## 8. Creature system

Creatures are the central feature. Each species should have:
- Unique name, species identifier, description, and visual concept
- One or two elemental affinities
- Base attributes
- Growth profile
- Temperament/personality possibilities
- Habitat and encounter conditions
- Taming preferences or requirements
- Abilities and learnset
- Evolution paths, if applicable
- Rarity and conservation/ecosystem role

### Initial attribute proposal

- Health
- Attack
- Defense
- Speed
- Focus (special ability strength or control)
- Loyalty (relationship stat; consider whether this should be a battle stat or a separate relationship value)

Keep combat stats separate from personality and relationship data. Do not let a single stat do too many jobs.

### Elemental affinities

Initial proposed affinities:
- Fire
- Water
- Earth
- Wind
- Lightning
- Ice
- Nature
- Shadow
- Light
- Arcane

The type interaction chart should be designed and tested before adding a large number of species. Avoid making every affinity simply strong or weak against several others without a clear balance model.

### Taming

Taming should feel more involved than a single capture-button action. Possible influences:
- Creature health or battle state
- Player actions and approach
- Preferred food or gifts
- Habitat and time of day
- Temperament
- Trust built through repeated encounters or quests
- Specialized tools, lures, or crafted items

The first prototype should use a simple, understandable success calculation and clear feedback. More nuanced behavior can be layered in later.

### Evolution

Potential evolution triggers:
- Level or experience threshold
- Bond / loyalty milestone
- Specific item
- Region or environmental condition
- Time of day or weather
- Battle achievement or learned ability
- Branching choices

Evolution should be species-specific and intentional. Not every creature needs to evolve.

### Creature ecosystem

Long-term ecosystem behaviors may include:
- Roaming and habitat preferences
- Group and pack behavior
- Predator/prey interactions
- Defensive behavior around nests or young
- Day/night activity
- Weather-dependent activity
- Seasonal migration
- Rare variants

For early development, simulate only a small number of nearby entities. Use simple, bounded behaviors rather than attempting a world-wide simulation.

## 9. Battle system

Initial direction: turn-based combat. Start with a clean 1v1 prototype, then support team battles and multi-creature formats.

Potential battle features:
- Physical and affinity-based abilities
- Accuracy, speed, status effects, and cooldown/resource costs
- Type/affinity interactions
- Environmental modifiers such as rain, snow, heat, or sandstorms
- Switching creatures
- Wild encounters, trainer battles, clan trials, and arenas

Potential later formats:
- 1v1
- 2v2
- 3v3
- Clan tournaments
- Special arena rules

Battle logic should be independent from UI and world movement so it can be tested and reused.

## 10. Exploration and traversal

The player explores on foot initially. Later, creature companions may enable:
- Swimming or water crossing
- Climbing or traversing steep terrain
- Breaking obstacles
- Finding hidden items
- Tracking rare creatures
- Gliding or other special traversal

These abilities should open optional routes and shortcuts without making the base world frustrating.

## 11. Other long-term systems

These are ideas, not first-milestone requirements:
- Player home and customizable habitat
- Breeding and inherited traits
- Crafting and gathering
- Player reputation with clans and settlements
- Creature research and bestiary completion
- Dynamic world events and migrations
- Rare variants and legendary creatures
- Underground battle clubs
- Grand tournaments and endgame challenges
- Multiplayer or shared-world features (only after the single-player game is solid)

## 12. Tone and narrative

The setting should be an original fantasy universe, with a blend of wonder, wilderness adventure, ancient mysteries, village life, and clan politics. This is a working direction and should remain flexible until the world bible is developed.

Avoid copying Pokémon names, creature designs, terminology, characters, lore, UI, or distinctive visual assets. The game should have its own identity.
