<p align="center">
  <a href="https://github.com/Baha808/aliens-vs-resistance/raw/download/Aliens.vs.Resistance.rwmod"><img src="pictures/button_mod.png" width="330" alt="Download the mod"></a>
  <a href="https://github.com/Baha808/aliens-vs-resistance/raw/download/Aliens.vs.Resistance.maps.zip"><img src="pictures/button_maps.png" width="330" alt="Download the maps"></a>
</p>

![Aliens vs Resistance](pictures/logo.jpg)

# Aliens vs Resistance

A mod for [Rusted Warfare](https://store.steampowered.com/app/647960/Rusted_Warfare__RTS/) with two new factions and six maps.
Aliens have colonized the Earth. What is left of humanity fights back with whatever it can weld together.

**Work in progress.** Balance changes often and there is no computer opponent for the two factions yet, so play it with friends.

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

- `mod/` is the mod itself
- `maps/` holds the maps and their preview pictures
- `CHANGELOG.md` lists what changed in every version
- `discord/` holds the short messages that are posted in Discord

## DEV build and release

| | DEV build | Release |
|---|---|---|
| Name in the mods menu | Aliens vs Resistance DEV | Aliens vs Resistance v0.14.3 |
| What is inside | `main` and all open pull requests | a finished version |
| When it is made | by itself, on every change | with a new version in `CHANGELOG.md` |
| Where | [pre-release "dev"](https://github.com/Baha808/aliens-vs-resistance/releases/tag/dev) | buttons at the top, [releases](https://github.com/Baha808/aliens-vs-resistance/releases/latest), Discord |

To test without downloading anything by hand, put [Play Aliens vs Resistance.bat](tools/Play%20Aliens%20vs%20Resistance.bat) into `Rusted Warfare/mods/units` and start the game with it. It gets the newest DEV build and the newest release first. Turn on only one of the two in the mods menu, they contain the same units. Maps are not updated by it.

## Publishing a new version

1. Change the mod in `mod/`. New or changed maps go into `maps/`, each `.tmx` with its `_map.png`. A new map gets into the download by itself, only the list of maps above is written by hand.
2. Write the new version at the top of `CHANGELOG.md`, for example `## 0.15.0 (5 January 2027)`, with what changed below it.
3. For a post in Discord, add `discord/0.15.0.md`. Without that file nothing is posted.
4. Bring it all to `main` together.

GitHub does the rest in about a minute: the release with the `.rwmod` and the maps, the files behind the two buttons at the top, then the post in Discord. Without a new version number in `CHANGELOG.md` nothing is published, also no new maps.

## Pictures

The moving pictures and the big pictures are staged scenes: real units, animations, effects, sounds and maps of the mod, put together outside the game.

## Thanks

The Abductor's lift beam is based on the one in AEA, the mod by SkaarjLord and the AEA community.

Many sounds are put together from free recordings (CC0): packs by Kenney, from OpenGameArt and from Warfork, collected in [CC0-Public-Domain-Sounds](https://github.com/lavenderdotpet/CC0-Public-Domain-Sounds), and gun recordings from freesound.org collected in [GunLib](https://github.com/Deases/GunLib).
