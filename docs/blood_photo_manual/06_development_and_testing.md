# Desktop UI, Shortcuts, and Testing

The `hphoto_ui` desktop studio is built with BloodHeroUI (`poraui`) on Blood's native GPU `ui` runtime, supporting live GPU texture upload (`ui_debug.Wish`), Light/Dark theme persistence, deterministic headless scene capture, and hostless UI harness tests.

## Desktop Menus and Inspector Layout

The window is organized into five studio regions:

1. **Menu & Action Header**: Seven desktop menus (`File | Edit | Image | Layer | Select | Filter | View`), Undo/Redo buttons, Zoom controls (`-`, `100%`, `+`), Light/Dark theme toggle, and the primary **Export** button.
2. **Context Tool Options Bar**: Displays the active tool chip (`Brush (B)`, `Move (V)`, etc.), live tool controls (brush Size/Hardness/Opacity, selection boolean modes, Magic Wand/Bucket tolerance, Gradient style, Crop Apply/Cancel, Transform/Flip, Edit Text), and the document name + dirty dot + dimensions chip.
3. **Left Tool Rail**: All 23 tools with Photoshop-compatible shortcuts, automatic 2-column layout on shorter windows, and live FG/BG color swatches.
4. **Center GPU Canvas**: Full-resolution composited preview with checkerboard transparency, marching-ants selection, optional grid & cyan guides (`Image > Image & Canvas…`), live stroke/crop overlays, and brush cursor ring.
5. **Right Studio Inspector**:
   - **Top Dock (5 tabs)**: **Props** (context-aware editor for Curves, Adjustments, Type, Shape, Fill, or Pixel layers), **Adjust** (all non-destructive adjustment layers, Auto Tone/Contrast/Equalize, and preset actions), **Hist** (RGB + Luminance histogram and stats), **Filter** (12 quick filter launchers), and **Color** (HSB `color_area`, Hue `color_slider`, Hex `color_field`, studio swatches, and `+ Solid Fill` / `+ Gradient Fill`).
   - **Bottom Dock (2 tabs)**: **Layers** (blend mode popover, opacity slider, visibility toggles, thumbnails, badges for Lock/`M`/`fx`, and bottom action bar) and **History** (Undo/Redo buttons plus one-click jump to any recorded state).

<!-- mdbooklet:image width="100%" align="center" caption="Color Studio tab featuring the HSB color picker area, Hue slider, Hex input, studio swatches, and one-click Solid/Gradient Fill layer creation" -->
![Color Studio tab with HSB color area, hue slider, hex input, and swatches](img/color_light.png)

## Keyboard Shortcuts

Shortcuts are active whenever no modal, menu, or Command Palette is open (focused text fields receive keystrokes first):

| Category | Shortcut | Action |
|---|---|---|
| Tools | `V` / `M` / `⇧M` / `L` / `W` | Move / Rect Marquee / Ellipse Marquee / Lasso / Magic Wand |
| Tools | `C` / `I` / `B` / `E` / `S` | Crop / Eyedropper / Brush / Eraser / Clone Stamp |
| Tools | `G` / `⇧G` / `O` / `⇧O` / `R` / `⇧R` / `Y` | Paint Bucket / Gradient / Dodge / Burn / Blur / Sharpen / Sponge |
| Tools | `T` / `U` / `⇧U` / `N` / `H` / `Z` | Type / Rect Shape / Ellipse Shape / Line / Hand / Zoom |
| Brush & Color | `[` / `]` / `X` / `D` | Decrease/Increase Brush Size / Swap FG & BG / Reset Colors |
| File | `⌘N` / `⌘O` / `⌘S` / `⇧⌘S` / `⌥⇧⌘S` | New / Open / Save / Save As / Export As |
| Edit | `⌘Z` / `⇧⌘Z` / `⌘X` / `⌘C` / `⌘V` | Undo / Redo / Cut / Copy / Paste |
| Edit | `⌫` / `⌥⌫` | Clear Selection / Fill with Foreground |
| Layer | `⇧⌘N` / `⌘J` / `⌘E` / `⌥⌘G` | New Layer / Layer via Copy / Merge Down / Clipping Mask |
| Select & Tone | `⌘A` / `⌘D` / `⇧⌘I` / `⌘I` / `⇧⌘U` | Select All / Deselect / Inverse Selection / Invert Colors / Desaturate |
| View & Palette | `⌘+` / `⌘−` / `⌘0` / `⌘1` / `⌘K` | Zoom In / Zoom Out / Fit on Screen / 100% / Command Palette |
| Crop | `Enter` / `Esc` | Apply Crop / Cancel Crop |

## Theme Persistence and Recent Files

- **Appearance**: the Sun/Moon toggle (or `View > Dark/Light Appearance`) switches at once. Light or dark is one setting for all Blood windows, kept in `~/.config/hero-blood/theme.env` (`THEME_DARK=true` or `false`), read and written by `command_line.Shade`.
- **Recent Files**: Up to 6 recently opened or saved paths are persisted in `$PATH_VAR/hphoto_ui_recent.txt` and shown in the Open File browser under **Recent**.

## Build, Install, and Run

```bash
make install      # build & install hphoto + hphoto_ui into ~/hero/bin
make run          # install both binaries, restart hphoto daemon, launch desktop window
make ui-run       # build and launch the local target/hphoto_ui window directly

hphoto_ui                        # opens the built-in 7-layer Sunset Coast demo
hphoto_ui path/to/artwork.psd    # opens a PSD, ORA, .bphoto, PNG, JPEG, or WebP file
```

## Build and Verification Gates

Every change must pass all verification gates before landing:

| Gate | Command | What It Verifies |
|---|---|---|
| Type-check UI | `blood check ui` | Full type-check of `hphoto_ui` |
| Library Unit Tests | `make test-libs` | Color math, 34 blend modes, raster ops, selections, doc/history, compositor, filters, codecs (PNG/QOI/TGA/PPM/bphoto/ORA/PSD), command engine (17 tests) |
| Server RPC Tests | `make test-server` | End-to-end OSchema RPC tests across `document`, `layer`, `edit`, and `system` domains against `std.sys.MemFs` |
| Hostless UI Harness | `make test-app` | 14 `poraui.scene.Harness` tests covering tools, layers, undo/redo, History jump, Color tab, Adjustments & Filters tabs, live filter preview dialogs, Layer Styles copy/paste, Image/Canvas/Guides modal, Open/Export file browser, Unsaved guard, desktop menus, blend popover, Command Palette, and freehand strokes |
| Headless Visual QA | `make snap` | Captures and validates 28 GPU-rendered PNGs (14 scenes × dark/light at `1280×820`) in `target/snaps/` |
| Documentation | `make docs-check` / `make docs-build` | Validates chapter order and builds PDF + ebook via `hdocs --strict` |
| Install | `make install` | Builds and atomically installs `hphoto` and `hphoto_ui` into `~/hero/bin/` |

## Pushing Changes

Keep `blood_lib` pushed before pushing `blood_photo`, then verify and land on `development` via `lab`:

```bash
blood check ui && make test-libs && make test-server && make test-app && make docs-check && make docs-build
lab repo push -m "Describe what changed"
```
