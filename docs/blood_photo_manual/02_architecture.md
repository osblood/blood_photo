# Architecture

Blood Photo separates pure, hostless imaging libraries under `lib/` from the thin `hphoto` executable in `app/`. Every core library is pure Blood with explicit capability bounds, enabling deterministic unit testing with zero GPU or display dependencies.

## Package Layout

Each repo-owned library is listed in `lib.own` and committed to Git, while shared Hero/PoraUI packages are mirrored read-only from `../blood_lib` and `../poraui` on every `make` via `lib.mk`.

| Package | Path | Capabilities | Responsibility |
|---|---|---|---|
| `photo_color` | `lib/photo_color` | pure (`[]`) | `Rgba8`, `RgbaF`, HSV/HSL/Lab/CMYK conversions, hex parsing, 34 blend modes, Porter-Duff compositing |
| `photo_raster` | `lib/photo_raster` | pure (`[]`) | `Surface`, `RectI`, `Affine2D`, Nearest/Bilinear/Bicubic resampling, transforms, `SelectionMask`, histograms |
| `photo_doc` | `lib/photo_doc` | pure (`[]`) | `Document`, `Layer`, `LayerKind`, `LayerMask`, 17 `Adjustment` definitions, `LayerStyles`, `VectorShape`, `History` |
| `photo_compose` | `lib/photo_compose` | pure (`[]`) | Recursive layer compositor, adjustment evaluator, pixel filters, SDF vector/gradient/style renderer, brush engine |
| `photo_io` | `lib/photo_io` | `[.Fs]` | PNG/JPEG/BMP/GIF/WebP/SVG, QOI, TGA, PPM, `.bphoto`, OpenRaster (`.ora`), and Photoshop (`.psd`) codecs |
| `photo_engine` | `lib/photo_engine` | `[.Fs]` | Interactive `Session`, Undo/Redo commit discipline, 103 JSON-parameterized commands, batch action runner |
| `hphoto` | `app` | UI + `[.Fs, ...]` | Unified CLI subcommands, PoraUI desktop workspace, `poraui.capture` scenes, `ui_debug` live socket |

## Dependency Direction

Libraries form a strict acyclic stack from bottom to top:

1. `photo_color` depends only on `std`.
2. `photo_raster` depends on `photo_color`.
3. `photo_doc` depends on `photo_color` and `photo_raster`.
4. `photo_compose` depends on `photo_color`, `photo_raster`, `photo_doc`, and Blood's first-party `color` and `noise` packages.
5. `photo_io` depends on `photo_compose` (plus lower layers) and Blood's `image`, `svg`, and `zip` packages.
6. `photo_engine` depends on `photo_io` (plus lower layers) and exposes one command surface to both CLI and UI.
7. `app` (`hphoto`) orchestrates `photo_engine`, `poraui`, `poraui.capture`, and `ui_debug`.

## Command-First Design

Every user edit—whether triggered by clicking a button in the desktop workspace, running `hphoto run` in a shell pipeline, or executing `hphoto batch` on a directory—passes through `photo_engine.execute(mut session, command_id, params_json)`. That guarantees identical pixel output, history snapshots, and error messages across interactive and automated workflows.
