# Legends of the Lost World

A 2D real-time Action RPG built with **Godot 4** and **GDScript**, targeting Android in landscape orientation.

## Design pillars
- Detailed pixel-art fantasy world
- Free movement and real-time combat
- Four heroes: Arin, Mira, Kael, and Lyra
- Exploration, quests, equipment, and ability progression
- Three independent save slots

## Development status

### Stage 1 — Project foundation
- [x] Godot project configuration
- [x] Main menu prototype
- [x] Initial world preview

### Stage 2 — UI and data foundation
- [x] Loading screen with threaded scene loading
- [x] Three-slot save/load data scaffold
- [x] Settings screen with master volume and fullscreen options
- [x] Initial four-hero party roster data
- [ ] Runtime testing in Godot
- [ ] Android device testing

### Stage 3 — Character and party foundation
- [x] Four hero profiles with roles and base attributes
- [x] Two starter abilities defined for each hero
- [x] Party manager autoload with leader selection
- [x] Greenwild party-camp screen to inspect heroes and select the party leader
- [ ] Character sprites, animation, and playable movement
- [ ] Runtime testing in Godot

The save system currently stores starter progress data. It will be connected to real character, inventory, quest, and world state as those gameplay systems are implemented.

## Open the project
1. Install Godot 4.x.
2. Clone or download this repository.
3. In Godot, choose **Import** and select `project.godot`.
4. Press **F5** to run the project.

This repository contains source files, not an APK. Android builds will be produced after gameplay and device testing.

## Planned development order
1. Project foundation and UI
2. Characters and party
3. World exploration
4. Real-time combat
5. Progression, inventory, and equipment
6. Quests and deterministic character recruitment
7. Save/load integration
8. Testing, optimization, and Android export


## Story direction
The canonical narrative direction is a hybrid of epic fantasy, anime JRPG character drama, and dark fantasy mystery. The seven-chapter story outline and character arcs are documented in [`docs/story_bible.md`](docs/story_bible.md).
