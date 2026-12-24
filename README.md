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

## wc3-rs and its MCP: to fix, found here

This map is where [wc3-rs](../wc3-rs), its MCP server
([wc3-mcp](../wc3-mcp)) and [wc3-run](../wc3-run) are tried. Its interface
(moved from a memory hack to jvm's frame natives) checked through the
tools against a screenshot, 2026-12-24, wc3 0.0.46.

The list is temporary: what's fixed (and checked here) is taken out of
it, and with the last one the section goes.

What worked: `ui_frames` gave every frame's rectangle, points and native
(`origin`), enough to compare to the pixel.

- **`ui_start` answers too early:** on the loading screen (20 frames; the
  map's own, about 1500, come later), so the caller sleeps and guesses.
  Wanted: wait for the map's UI, or say in `status` which it is.
- **The game can't be seen or pressed:** no tool gives its picture, none
  clicks a button or a dialog. At the start the user had to press a button
  by hand (`press_key=0` was in the map; what asked for it isn't looked
  into), and moved the world's frame (`CWorldFrameWar3`) in the layers
  view by accident: the world was gone from the screen. Wanted: a
  picture, a click, a change of Edit UI undone, and a frame not dragged
  before it's meant.
- **`ui_frames` `shown`** goes by the frame's own flag: what's inside a
  hidden dialog (Log, Alliances ...) is given as shown. 827 frames, 108
  thousand characters, more than a client takes. Wanted: shown with all
  its parents; a frame's subtree alone; an offset.
- **Names `ui_frames` gives aren't taken back:** `children` has
  `ORIGIN_FRAME_INFO_BAR 0`, but `frame` refuses it and `find` finds
  nothing: only the id, which is another each run.
- **A nameless frame's way isn't said:** the inventory's cover is
  `BlzFrameGetChild(BlzGetOriginFrame(ORIGIN_FRAME_INFO_BAR, 0), 7)`, but
  the answer has no `origin` for it, and `children` can't be counted (a
  simple frame's regions are among them, the order is another).
- **`jass_natives` doesn't know jvm's:** in a project with `script=jvm`,
  `ORIGIN_FRAME` gives 0 (only common.j, Blizzard.j, common.ai are read),
  though the build and `code_check` know them.
- **`project_build` `compare`** refuses a build with `script=jvm` ("no
  war3map.j in it": its script is `war3map.jvm`), and nothing is built.
- **`ui_start` takes `project`** for what it works on; by wc3-mcp's
  rule (its README, Rules) it's `path` (as `test_map`).
- **wc3-run: `BlzGetLocalClientWidth`/`Height` in logical pixels**
  (decided by the user, 2026-12-24; not done). Now they're the display's
  own: 2880 for a window of 1440 points at scale 2, so a map that lays its
  UI out in pixels (`src/main/libraries/GUI.j`: `i * 0.8 / BlzGetLocalClientWidth()`)
  has it half the size. A map asks the size to lay out by it, and frames
  are placed in 0.8 × 0.6 anyway: nothing gets less sharp. To do in wc3-run:
  - `src/game/frames.rs`: `client_width`, `client_height` divided by
    `host::scale()`, rounded; only these two;
  - left in the display's pixels: `frames::window()` (`frame_cage.rs`
    uses it) and the size the game itself is told (its display modes, the
    back buffer);
  - said in `jvm.j` by the two natives and in wc3-run's README; the test
    map `frames` (`window [...]`) expects the logical size;
  - if a map ever needs the display's pixels: a native of its own giving
    the scale.

  Check: this map in a window of 1440x1080 points at scale 2 gets 1440 and
  1080, its health bar (400 pixels) is 400 points wide, `ui_frames` gives
  it 0.2222 of 0.8 (0.1111 now). The map's code stays as it is.
