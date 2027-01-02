# Architecture

Blood Photo separates pure, hostless imaging libraries under `lib/` from two thin executables: `server/` (`hphoto`, headless CLI and OSchema binary RPC daemon) and `ui/` (`hphoto_ui`, native GPU PoraUI desktop studio). Every core imaging package is pure Blood with explicit capability bounds, enabling deterministic unit testing with zero GPU or display dependencies.

```mindmap
# Blood Photo
- Core (lib/)
  - photo_color & photo_raster
  - photo_doc & photo_compose
  - photo_io & photo_engine
- Server (server/)
  - hphoto CLI
  - OSchema RPC (4 domains)
- Studio (ui/)
  - hphoto_ui (PoraUI GPU)
  - Elm Model & deferred I/O
```

## Package Layout

Repo-owned libraries are listed in `lib.own` and committed to Git, while shared Hero and PoraUI packages are mirrored from `../blood_lib` and `../poraui` by `hlab make libs`.

| Package | Path | Capabilities | Responsibility |
|---|---|---|---|
| `photo_color` | `lib/photo_color` | pure (`[]`) | `Rgba8`, `RgbaF`, HSV/HSL/Lab/CMYK conversions, hex parsing, 34 blend modes, Porter-Duff compositing |
| `photo_raster` | `lib/photo_raster` | pure (`[]`) | `Surface`, `RectI`, `Affine2D`, Nearest/Bilinear/Bicubic resampling, transforms, `SelectionMask`, histograms |
| `photo_doc` | `lib/photo_doc` | pure (`[]`) | `Document`, `Layer`, `LayerKind`, `LayerMask`, 17 `Adjustment` definitions, `LayerStyles`, `VectorShape`, `History` |
| `photo_compose` | `lib/photo_compose` | pure (`[]`) | Recursive layer compositor, adjustment evaluator, pixel filters, SDF vector/gradient/style renderer, brush engine |
| `photo_io` | `lib/photo_io` | `[.Fs]` | PNG/JPEG/BMP/GIF/WebP/SVG, QOI, TGA, PPM, `.bphoto`, OpenRaster (`.ora`), and Photoshop (`.psd`) codecs |
| `photo_engine` | `lib/photo_engine` | `[.Fs]` | Interactive `Session`, Undo/Redo commit discipline, 103 JSON-parameterized commands, batch action runner |
| `photo_server` (`hphoto`) | `server/` | `[.Fs, .Net, ...]` | Headless CLI subcommands, OSchema generated RPC dispatch (`server/gen/`), embedded `services/blood_photo/` metadata |
| `hphoto_ui` | `ui/` | UI + `[.Fs, ...]` | Elm-style `Model`/`draw`/`on` PoraUI desktop studio (`model.blood`, `view.blood`, `menus.blood`, `files.blood`, `gesture.blood`, `main.blood`) |

## Dependency Direction

Libraries form a strict acyclic stack from bottom to top:

1. `photo_color` depends only on `std`.
2. `photo_raster` depends on `photo_color`.
3. `photo_doc` depends on `photo_color` and `photo_raster`.
4. `photo_compose` depends on `photo_color`, `photo_raster`, `photo_doc`, and Blood's first-party `color` and `noise` packages.
5. `photo_io` depends on `photo_compose` (plus lower layers) and Blood's `image`, `svg`, and `zip` packages.
6. `photo_engine` depends on `photo_io` (plus lower layers) and exposes one command surface to CLI, RPC, and desktop UI.
7. `server/` (`hphoto`) and `ui/` (`hphoto_ui`) sit independently on top of `photo_engine` so `hphoto` links zero windowing or GPU libraries.

## Pure UI Model & Deferred Host I/O

Inside `ui/`, all UI state transitions live in pure functions (`update_model`, `gesture_step`, `draw_editor`). Filesystem actions (`ListDir`, `OpenFile`, `SaveFile`, `ExportFile`) are queued on `Model.pending_io: Option<IoTask>` and executed by `ui/main.blood` on the host turn loop. This keeps the entire desktop UI testable in hostless `poraui.scene.Harness` unit tests (`ui/app_tests.blood`) without touching disk or opening a window.

## Engine in Numbers

```chart
type  = "bar"
title = "Blood Photo Engine Capabilities"
x     = ["Commands", "Blend Modes", "Tools", "Adjustments", "Filters", "Formats", "Layer Styles"]

[[series]]
name = "Count"
data = [103, 34, 23, 17, 20, 12, 7]
```

## Command-First Design

Every user edit—whether triggered by a desktop menu, a canvas drag gesture, a live parameter dialog, `hphoto run`, `hphoto batch`, or a binary RPC call—routes through `photo_engine.execute(mut session, command_id, params_json)`. That guarantees identical pixel results, undo history entries, and validation errors everywhere.
