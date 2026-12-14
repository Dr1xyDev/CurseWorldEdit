# CurseWorldEdit

Building plugin for [CurseStone](https://github.com/CurseStoneORG/CurseStone) with a selection stick, a paint axe and undo.

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![API](https://img.shields.io/badge/CurseStone%20API-2.0.1-green)
![License](https://img.shields.io/badge/license-LGPL--3.0--or--later-lightgrey)

## Features

- Two-corner selection with a stick, works with touch taps on mobile
- Paint axe that stamps spheres of a chosen block on any surface
- Fill, walls, outline, replace and sphere tools
- Undo for the last 5 actions, each one reverted with a single bulk write
- Bulk block API, so large edits cost a handful of calls instead of one per block

## Requirements

- CurseStone with plugin API 2.0.1
- Operator permission to run the commands
- `trusted: true` in `plugin.yml`, because the plugin uses `world.fill`, `world.setBlocks` and `player.giveItem`, which are hidden from sandboxed plugins

## Installation

1. Download or clone this repository
2. Copy the `CurseWorldEdit` folder into the `plugins/` folder of your server
3. Start or restart the server

## Quick start

1. Run `/givecwe` to get the selection stick
2. Left tap a block for pos1, right tap another block for pos2
3. Run `/cwe set 41` to fill the selection with gold blocks
4. Run `/cwe undo` to revert it

To paint with the axe:

```
/cwe brush 35:14 3
/cwe wand on
```

Then tap any surface with the golden axe

## Commands

| Command | Description |
| --- | --- |
| `/givecwe` | Get the selection stick |
| `/gid` | Show the held item id and meta |
| `/cwe pos1\|pos2 [x y z]` | Set a corner, defaults to your position |
| `/cwe sel` | Show the selection |
| `/cwe clear` | Clear the selection |
| `/cwe set <id[:meta]>` | Fill the selection |
| `/cwe walls <id[:meta]>` | Build the side walls |
| `/cwe outline <id[:meta]>` | Build the outer frame |
| `/cwe replace <from[:meta]> <to[:meta]>` | Swap one block for another |
| `/cwe sphere <id[:meta]> [radius]` | Build a sphere centered on pos1 |
| `/cwe brush <id[:meta]> [radius]` | Set the paint block |
| `/cwe brush off` | Clear the paint block |
| `/cwe wand [on\|off]` | Toggle the paint axe |
| `/cwe undo` | Revert the last action |
| `/cwe help` | List all commands |

Block specs use the form `id` or `id:meta`, for example `41` or `35:14`

## Limits

| Setting | Value |
| --- | --- |
| Selection volume | 32768 blocks |
| Block id | 0 to 255 |
| Block meta | 0 to 15 |
| Brush radius | 1 to 6, default 3 |
| Sphere radius | 1 to 12, default 4 |
| Undo history | 5 actions |

## Project structure

```
CurseWorldEdit/
├── plugin.yml
└── src/
    ├── main.lua          entry point
    ├── config.lua        constants
    ├── state.lua         per-player state
    ├── util/             text, blockspec, players
    ├── edit/             selection, shapes, undo
    ├── tools/            wands
    ├── commands/         register, cwe, dispatch, build, tools, select, history, help
    └── events/           interact, block_break
```

Modules are loaded with `import("path")`, relative to `src/`

## License

Licensed under the GNU Lesser General Public License v3.0 or later
See [LGPL-3.0](https://www.gnu.org/licenses/lgpl-3.0.html)

## Author

Dr1xyDev
