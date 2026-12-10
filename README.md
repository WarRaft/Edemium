# Edemium

A single-player story map for Warcraft III 1.26a: an action RPG about
climbing the Tower of Edemium, whose stairs are said to lead to Eden.
Released 4 November 2017 (hotfix 1.0a, 5 November 2017).

- Project page: [xgm.guru/p/edemium](https://xgm.guru/p/edemium/index)
- Download (1.0a, 33 MB): [xgm.guru/p/edemium/edemiumdownload](https://xgm.guru/p/edemium/edemiumdownload)

## The story

Arkt, a student at the Supreme Magic Centre, hears Archmage Naim lecture
on the Tower of Edemium and starts dreaming of a sphere in a castle that
calls to him. He steals a spell, gets into the Archive, and finds the
mage Incant and his castle nearby. In the castle's Artefactorium he finds
the sphere and a portal that no longer works. He summons the spirit of
Beba, an inventor-mage who knew the tower best: Beba is bound to help him
reach Eden, and Arkt promises to set him free afterwards. Beba's notes
are the "Laws of Edemium".

## The game

- **The tower:** 60 levels: generated dungeons, arenas, merchants,
  bosses, random events. A level is done when its points are reached.
  Five difficulties change the monsters' strength, health and rewards.
- **Combat:** a monster shows one of three icons; the matching skill
  key pressed in time hurts it and heals the hero, a miss does the
  opposite. Up to four skills are tied to combos of 3, 5, 7 and 9 hits:
  the fewer mistakes, the more often the hero casts them.
- **Skills and secrets:** 12 skills to upgrade; 20 secrets (passive
  talents) found on monsters and items, shown on the Workshop's wall and
  opened with a Core by putting in the right elements in the right
  amounts.
- **Items:** hundreds of generated items; chests of several qualities
  opened with keys monsters drop; a treasury after a level;
  disenchanting; scrolls and potions, and a merchant who roams the
  tower. A healing potion of 3 charges a spirit refills every 1.5
  minutes.
- Saves carry over between the map's versions.

## Playing

Only Warcraft III **1.26a** runs it (it uses memory hacks and
RenderEdge: newer patches crash). Play full screen so the interface
isn't broken. The music is a separate archive (on the download page),
unpacked into the game's folder.

## Authors

- **Sozidar**: the project's lead.
- **Arctide**: the author.

With thanks to Obelick (ideas, testing, interactive objects),
LongbowMan (converted model packs), TheDragon (the wall model),
БегущийПоВетруБобёр (the enchantment that turns enemies into cheese),
Alexander122 and DemonoiD (reviews). The levels and items come from the
author's [dungeon generator](https://xgm.guru/p/wc3/dungeongenerator)
and [item generator](https://xgm.guru/p/wc3/itemgenerator).

## This repository

The map as files: `root/` holds the map's files (made from
`Edemium_1.0a.w3x` by the WC3 extension's Convert to Folder), `wc3.bni`
is the project (the game's folder, the root, the build). Build the map
with WC3: Build Map (`build/map.w3x`, not in git).
