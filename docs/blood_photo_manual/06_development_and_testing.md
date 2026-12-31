# Desktop UI, Development, and Testing

The `hphoto` desktop application is built with BloodHeroUI (`poraui`) on Blood's native GPU `ui` runtime, supporting live GPU texture upload (`ui_debug.Wish`), dark and light studio themes, deterministic headless scene capture, and hostless UI harness tests.

## Desktop Workspace

Launching `hphoto` (or `hphoto path/to/file.psd`) opens a four-region studio layout:

1. **Top Toolbar**: Document title & size badge, Demo/Blank starters, Undo/Redo, Brush Stroke, Flatten, Zoom controls (`-`, `100%`, `+`), and Light/Dark theme switch.
2. **Left Tool Rail**: Quick-select tools with Photoshop-compatible shortcut hints (`V`, `M`, `W`, `B`, `E`, `G`, `U`, `T`, `I`, `Z`), Foreground/Background color wells, Swap button, and quick swatches.
3. **Center Canvas Viewport**: Live composited RGBA image rendered via `ui.View.image` when running on a native GPU window (and via an automatic pixel mosaic fallback in headless `poraui.capture` renders), paired with dimensions, active tool, and mean luminance metadata.
4. **Right Inspector**: Four tabbed panels:
   - **Layers**: Add Pixel/Shape/Text layers, cycle blend modes, adjust opacity slider, duplicate/delete/reorder, and toggle visibility top-to-bottom.
   - **Adjust**: Live Brightness/Contrast/Vibrance sliders plus 8 one-click non-destructive adjustment presets.
   - **Filters**: 10 pixel filters applied directly to the active layer (respecting any active selection).
   - **Stats**: Live 32-bucket luminance histogram, Mean/Median/StdDev pixel statistics, and interactive History list.

## Build and Verification Gates

Every change must pass all three test layers plus documentation validation before landing:

| Gate | Command | What It Verifies |
|---|---|---|
| Type-check & Lint | `make check` | `blood --all-errors check`, zero `blood lint` findings, all unit + harness tests |
| Library Unit Tests | `make test-libs` | Color math, all 34 blend modes, raster ops, selections, doc/history, compositor, filters, codecs (PNG/QOI/TGA/PPM/bphoto/ORA/PSD), command engine |
| Hostless UI Harness | `make test-app` | `poraui.scene.Harness` workflows clicking tools, adding shapes, undoing, switching tabs, applying adjustments/filters, toggling theme, asserting both `Model` and `speak()` |
| Headless Visual QA | `make snap` | Captures 8 PNGs (`editor`, `adjustments`, `filters`, `empty` in dark and light themes at `1280x820`) into `target/snaps/` and validates PNG headers and dimensions |
| Documentation | `make docs-check` / `make docs-build` | Validates chapter ordering and builds PDF + ebook via `hdocs --strict` |
| Install | `make install` | Builds and atomically installs `hphoto` to `~/hero/bin/hphoto` |

## Pushing Changes

Keep `blood_lib` pushed before pushing `blood_photo`, then land on `development` via `lab`:

```bash
make check
make docs-build
make push M="Describe what changed"
```
