<p align="center">
  <a href="https://github.com/Baha808/aliens-vs-resistance/raw/download/Aliens.vs.Resistance.rwmod"><img src="pictures/button_mod.png" width="330" alt="Download the mod"></a>
  <a href="https://github.com/Baha808/aliens-vs-resistance/raw/download/Aliens.vs.Resistance.maps.zip"><img src="pictures/button_maps.png" width="330" alt="Download the maps"></a>
</p>

![Aliens vs Resistance](pictures/logo.jpg)

# Aliens vs Resistance

A mod for [Rusted Warfare](https://store.steampowered.com/app/647960/Rusted_Warfare__RTS/) with two new factions and six maps.
Aliens have colonized the Earth. What is left of humanity fights back with whatever it can weld together.

**Work in progress.** Balance changes often. There is a first, simple computer opponent: it always plays the aliens, and it is no match for a friend yet.

## Install

1. Download the mod and the maps with the two buttons at the top.
2. Remove older copies of the mod from `Rusted Warfare/mods/units`.
3. Put the `.rwmod` file into `Rusted Warfare/mods/units`.
4. Unpack the maps zip into `Rusted Warfare/mods/maps`.
5. Start the game and turn the mod on in the mods menu.

It needs Rusted Warfare 1.15 or newer. Everybody in a match needs the same version of the mod. The buttons always give you the newest one, [CHANGELOG.md](CHANGELOG.md) says what is new.

## The two sides

### Aliens
Few units, and every one of them is a hero with abilities. Buildings drop from orbit, research unlocks new weapons.

![Alien base](pictures/alien_base.jpg)
![Judge, Executor, Peacekeeper, Suppressor and Watcher](pictures/heroes.jpg)

Units: Orbiter, Abductor, Enforcer, Gendarme, Peacekeeper, Executor, Oppressor, Suppressor, Watcher, Despot, Judge.

### Resistance
Cheap fighters, trucks and tanks made of junk, and drones. They collect scrap from dead aliens and turn it against them. Their buildings can pack up into lorries and move, and their tunnels connect the whole map.

![Base of the Resistance](pictures/resistance_base.jpg)

| | |
|---|---|
| ![Tunnel](https://github.com/Baha808/aliens-vs-resistance/raw/download/tunnel.gif) | ![Shahed drones](https://github.com/Baha808/aliens-vs-resistance/raw/download/drones.gif) |
| Tunnels: come out behind them | Shaheds on a Stargate |
| ![Oghuz digs in](https://github.com/Baha808/aliens-vs-resistance/raw/download/oghuz.gif) | ![Battle](https://github.com/Baha808/aliens-vs-resistance/raw/download/battle.gif) |
| The Oghuz digs in and reaches 450 | Everything at once |

![Convoy](pictures/convoy.jpg)

Units: Field Engineer, Sarbaz, Ulan, Otshashar, Batyr, Mergen, Medic, Commissar, General, Drone Commander, Tank Commander, Shahed, Qarlygash, Anka, Bayraktar, Sarmat, Kipchak, Naiman, Aspan, Oghuz.

## Maps

| Map | Players |
|---|---|
| Kokaral | 2 |
| Temirtau | 2 |
| Disco Bloodbath | 4 |
| Qatonqaraghay | 4 |
| Qarakol | 4 |
| Baiqongyr | 6 |

![Temirtau](pictures/temirtau.jpg)
![Qarakol](pictures/qarakol.jpg)

The maps need the mod.

## Languages

English, Russian and Kazakh.

## What is where

- The mod itself lies at the top: `aliens/`, `humans/`, `map_objects/`, `strategic_point/`, `start/`, `sounds/`, `emblems/`, `testing/`, `all-units.template` and `mod-info.txt`
- `maps/` holds the maps and their preview pictures
- `CHANGELOG.md` lists what changed in every version
- `discord/` holds the short messages that are posted in Discord

## Two branches

| | `dev` | `main` |
|---|---|---|
| For | testing, all changes go here | releases |
| Name in the mods menu | Aliens vs Resistance DEV | Aliens vs Resistance v0.14.3 |
| A change | is there after a pull, nothing gets published | with a new version: release, download buttons and Discord |

### Testing with GitHub Desktop

1. File, Clone repository, `Baha808/aliens-vs-resistance`. The local path has to be in `Rusted Warfare/mods/units`.
2. Choose the branch `dev` at the top.
3. From then on: "Fetch origin", "Pull origin", then start the game or reload the mods.

Turn on either the DEV version or a release in the mods menu, not both. They contain the same units.

### Publishing a new version

1. On `dev`, write the new version at the top of `CHANGELOG.md`, for example `## 0.15.0 (5 January 2027)`, with everything that changed since the last one. Until then changes can be collected there under `## Unreleased`.
2. For a post in Discord, add `discord/0.15.0.md`. Without that file nothing is posted.
3. Merge `dev` into `main`.

GitHub does the rest in about a minute: the release with the `.rwmod` and the maps, the files behind the two buttons at the top, then the post in Discord. Without a new version number in `CHANGELOG.md` nothing is published. New maps in `maps/` (`.tmx` and `_map.png`) get into the download by themselves, only the list of maps above is written by hand.

## Pictures

The moving pictures and the big pictures are staged scenes: real units, animations, effects, sounds and maps of the mod, put together outside the game.

## Thanks

The Abductor's lift beam is based on the one in AEA, the mod by SkaarjLord and the AEA community.

Many sounds are put together from free recordings (CC0): packs by Kenney, from OpenGameArt and from Warfork, collected in [CC0-Public-Domain-Sounds](https://github.com/lavenderdotpet/CC0-Public-Domain-Sounds), and gun recordings from freesound.org collected in [GunLib](https://github.com/Deases/GunLib).
