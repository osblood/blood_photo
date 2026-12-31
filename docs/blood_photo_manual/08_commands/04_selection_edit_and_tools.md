# Selection, Edit, Painting & View Commands

This page documents the remaining 24 engine commands across the `selection` (12), `edit` (6), `paint` (3), `history` (2), and `analysis` (1) categories, along with viewport navigation controls in `hphoto_ui` and all `hphoto` CLI subcommands.

## Selection Commands (`select.*`)

Selection creation commands accept an optional `op` parameter controlling boolean mask composition: `"replace"` (default), `"add"`, `"subtract"`, or `"intersect"`.

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `select.rect` | `x` (0), `y` (0), `width` (w/2), `height` (h/2), `op` (`"replace"`) | Rectangular marquee selection |
| `select.ellipse` | `x` (0), `y` (0), `width` (w/2), `height` (h/2), `op` (`"replace"`) | Elliptical marquee selection |
| `select.polygon` | `points` (`"x,y x,y ..."`, min 3 points), `op` (`"replace"`) | Polygonal lasso selection |
| `select.wand` | `x` (0), `y` (0), `tolerance` (`0..255`, default `32`), `contiguous` (`true`), `op` (`"replace"`) | Magic Wand color similarity selection on the composite image |
| `select.all` | `{}` | Select the entire canvas |
| `select.none` | `{}` | Clear the active selection |
| `select.invert` | `{}` | Invert the active selection mask |
| `select.feather` | `radius` (4) | Feather (soften) selection edges by `radius` pixels |
| `select.expand` | `radius` (`0..64`, default `4`) | Expand the active selection outward |
| `select.contract` | `radius` (`0..64`, default `4`) | Contract the active selection inward |
| `select.border` | `radius` (`1..64`, default `4`) | Convert the selection into a border band around its edge |
| `select.layerPixels` | `{}` | Load the active layer's opaque alpha channel as the selection |

## Edit & Clipboard Commands (`edit.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `edit.copy` | `{}` | Copy selected pixels (or active layer) to the session clipboard |
| `edit.cut` | `{}` | Copy selected pixels to the session clipboard and clear them |
| `edit.paste` | `{}` | Paste clipboard pixels as a new layer above the active layer |
| `edit.clear` | `{}` | Clear selected pixels (or entire active layer) to transparent |
| `edit.fill` | `color` (fg color) | Fill the selection or active layer with a solid color |
| `edit.stroke` | `color` (fg color), `width` (`1..64`, default `3`) | Stroke the outline of the active selection |

## Painting & Retouching Commands (`paint.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `paint.stroke` | `points` (`"x,y x,y ..."`) or `x0`, `y0`, `x1`, `y1`, `radius`, `hardness`, `opacity` (`1.0`), `color` (fg), `mode` (`"paint"` \| `"erase"` \| `"dodge"` \| `"burn"` \| `"blur"` \| `"sharpen"` \| `"saturate"` \| `"desaturate"` \| `"clone"`), `dx` (0), `dy` (0) | Apply a single-coverage brush or retouching stroke along a polyline |
| `paint.fill` | `x` (0), `y` (0), `color` (fg), `tolerance` (`0..255`, default `32`) | Paint Bucket contiguous flood fill from `(x, y)` |
| `paint.gradient` | `x0` (0), `y0` (0), `x1` (width), `y1` (0), `from` (fg), `to` (bg), `style` (`"linear"` \| `"radial"`, default `"linear"`) | Render a pixel gradient directly onto the active pixel layer |

## History & Analysis Commands (`history.*`, `histogram.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `history.undo` | `{}` | Step backward one state in the session history stack |
| `history.redo` | `{}` | Step forward one state in the session history stack |
| `histogram.compute` | `{}` | Compute composite RGB and luminance histogram (returned in `data_json`) |

### Selection & Retouching Example

```bash
hphoto run portrait.png \
  --cmd select.ellipse --params '{"x":180,"y":120,"width":280,"height":340}' \
  --cmd select.feather --params '{"radius":16}' \
  --cmd select.invert \
  --cmd filter.blur.gaussian --params '{"radius":8}' \
  --cmd select.none \
  --out portrait_bokeh.png
```

## Desktop Viewport & Tool Controls (`hphoto_ui`)

Viewport navigation and interactive tool selection live in the desktop UI layer (`hphoto_ui`) rather than the headless document engine, because they do not mutate document pixels or history:

| Action | Shortcut | Behavior |
|---|---|---|
| Zoom In / Out | `⌘+` / `⌘-` or `⌘`/`⌥` + Wheel | Zoom viewport smoothly around center |
| Actual Pixels / Fit Canvas | `⌘1` / `⌘0` | Reset zoom to `100%` or fit the canvas inside the stage |
| Hand Pan | `H` (or Mouse Wheel) | Pan the canvas viewport |
| Toggle Grid / Guides / Rulers | `View` menu | Show or hide alignment overlays without affecting exports |
| Command Palette | `⌘K` | Search and invoke any of the 103 engine commands |

## `hphoto` CLI Subcommands

The headless `hphoto` binary exposes both document processing subcommands and standard Hero service lifecycle flags:

| Subcommand / Flag | Syntax | Description |
|---|---|---|
| `commands` | `hphoto commands [--json]` | List all 103 registered `photo_engine` commands |
| `info` | `hphoto info <FILE> [--json]` | Print document dimensions, DPI, and layer stack |
| `new` | `hphoto new <OUT> [--width W] [--height H] [--fill #RRGGBB] [--demo]` | Create a blank canvas or the 7-layer Sunset Coast demo document |
| `convert` | `hphoto convert <IN> <OUT> [--format EXT] [--quality 1-100]` | Convert between supported image and layered formats |
| `run` | `hphoto run <IN> (--cmd ID [--params JSON])... --out <OUT> [--quality 1-100]` | Execute a chain of engine commands headlessly and save the result |
| `batch` | `hphoto batch --actions <FILE.json> --in <DIR> --out <DIR> [--format EXT] [--quality 1-100]` | Run a JSON `ActionStep` pipeline across every supported image in a directory |
| `--server` | `hphoto --server [NAME]` | Run the foreground OSchema binary RPC daemon (default instance: `blood_photo`) |
| `--start` / `--stop` / `--restart` / `--status` | `hphoto --start` (etc.) | Manage the background daemon under `hero_proc` |
| `--logs` / `--meta` / `--version` / `--help` | `hphoto --logs [-n 200]` | Inspect daemon logs, embedded OSchema metadata, version, or usage help |
