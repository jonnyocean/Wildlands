# Gameplay Systems — Wildlands

## Architecture principles

- Keep gameplay rules separate from presentation.
- Prefer small, focused systems with clear responsibilities.
- Use data-driven definitions for creatures, abilities, items, NPC dialogue, and encounters.
- Use signals/events for communication between loosely coupled systems where appropriate.
- Avoid a giant global singleton that owns every feature.
- Save stable IDs and state, not fragile scene-node references.
- Make core rules testable without requiring a full game scene.

## Player and world movement

First milestone:
- 8-directional or 4-directional movement (choose one and be consistent)
- Collision against map obstacles
- Camera follows player
- Basic interaction input
- A simple map transition or doorway if time allows

Movement should feel responsive and not slide unpredictably. Keep movement speed and collision settings configurable.

## Interaction

Use a consistent interaction interface for:
- NPCs
- Doors and buildings
- Signs and points of interest
- Creature encounter triggers
- Shops and stations later

Show a contextual prompt when the player is in range. Keep input handling centralized enough to avoid every interactable implementing its own conflicting controls.

## Encounters

Start with visible creatures in the overworld if feasible. A simple proximity or interaction trigger can begin an encounter. Avoid random encounter complexity until the basic flow is stable.

## Taming

Prototype a clear taming loop:
1. Enter a wild encounter.
2. Observe the creature and its state.
3. Choose a simple action such as approach, offer food, or use a basic taming tool.
4. Resolve success using a transparent, tunable formula.
5. On success, add the creature to the player's collection.
6. On failure, show feedback and allow the encounter to continue or end.

Do not implement a complicated hidden probability system in the first pass.

## Battle

Keep a battle model separate from the battle UI:
- Combatant state
- Ability definitions
- Turn order
- Action resolution
- Damage calculation
- Status effects (later)
- Win/loss result

First prototype: one player creature versus one wild creature, a small ability set, readable battle log, and a clear end state.

## Inventory and party

Future data model should distinguish:
- Creature collection / storage
- Active party
- Items
- Equipment (if introduced)

Do not assume the player can carry every creature in the active party. Decide party limits during balancing.

## Save system

Plan early for saving:
- Player position and region
- Player progression
- Inventory
- Creature collection and party
- Quest flags
- World state that must persist

Use versioned save data and stable IDs. For the first milestone, a simple local save can be deferred until movement and map transitions work, but avoid architecture that makes saving impossible.

## Ecosystem simulation

Long-term:
- Simulate only nearby creatures at full detail.
- Use simplified or dormant state for distant wildlife.
- Make behavior deterministic where possible for debugging.
- Keep entity counts bounded.
- Separate behavior state from visual animation.

## Performance and platform strategy

Build for PC first, but avoid unnecessary platform assumptions:
- Scalable UI layouts
- Input abstraction for keyboard, controller, and touch later
- Configurable resolution and window behavior
- Avoid hard-coded screen dimensions
- Keep assets optimized and organized
- Test browser/mobile export feasibility before committing to platform-specific systems

## Testing

Add tests for pure gameplay logic when practical:
- Damage calculation
- Affinity interactions
- Taming probability / rules
- Experience and progression
- Save/load serialization
- Encounter selection
