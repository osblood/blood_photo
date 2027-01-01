# Blood Photo (`blood_photo` / `hphoto` + `hphoto_ui`)

**Native non-destructive raster photo editor and headless OSchema RPC imaging service written in pure Blood (`0.0.29`), ported from [PhotoCraft](https://github.com/storytold/photocraft).**

Two cleanly separated Hero binaries:
- **`hphoto`** (`server/`) — **100% headless** OSchema binary RPC daemon (`--server`, `--start`, `--stop`, `--status`, `--logs`, `--meta`, `--version`) + full imaging CLI (`new`, `info`, `convert`, `run`, `batch`, `commands`). Links **zero** X11/Wayland/Vulkan/GUI libraries.
- **`hphoto_ui`** (`ui/`) — Native GPU desktop photo editor built on BloodHeroUI (`poraui`) with live GPU texture upload (`ui_debug.Wish`), Light/Dark themes, headless `poraui.capture` scenes, and hostless `poraui.scene.Harness` tests.

## Core Capabilities

- **Non-destructive layered compositor**: Pixel, Group (PassThrough & isolated), Adjustment, Fill (Solid & 5 Gradients), anti-aliased SDF Vector Shapes, and Type layers, with pixel masks, clipping masks, live Layer Styles (Drop Shadow, Outer Glow, Stroke, Color Overlay), and all **34 PhotoCraft blend modes** (28 Photoshop + 6 Paint.NET).
- **17 live adjustment types & 20 pixel/procedural filters**: Brightness/Contrast, Levels, monotonic spline Curves, Exposure, Vibrance/Temperature/Tint, Hue/Saturation, Color Balance, Black & White, Photo Filter, Channel Mixer, 3D `.cube` Color Lookup, Invert, Posterize, Threshold, Gradient Map, Shadows/Highlights, Desaturate, Auto Tone/Contrast, Equalize, fast 3-pass separable Gaussian Blur, Motion Blur, Unsharp Mask, High Pass, Sobel Find Edges, Emboss, Mosaic, Film Grain, Vignette, Twirl, Wave, Chromatic Aberration, and Perlin fBm Clouds.
- **Multi-format I/O**: `.bphoto` lossless layered archive, Photoshop **`.psd`** (8BIM records + PackBits RLE) and OpenRaster **`.ora`** (both keep the layers as pixels: text and shapes cannot be edited any more, and adjustment layers have no effect), PNG, JPEG, BMP, GIF, WebP, SVG import, QOI, TGA, and PPM.
- **OSchema Binary RPC Backend (`services/blood_photo/`)**: 32 typed RPC methods across 4 domains (`document`, `layer`, `edit`, `system`) with embedded service metadata (`--meta`) and `hero_router` JSON-RPC/MCP compatibility.

## Build, Test, and Install

```bash
make gen          # generate server/gen/*_api.blood and carried metadata from services/blood_photo/
make check        # type-check, gen-check, lint, and unit tests
make install      # build and install both hphoto (headless) and hphoto_ui (desktop) into ~/hero/bin
make snap         # capture and verify 8 headless dark/light QA screenshots in target/snaps/
make docs-build   # build the manual in docs/blood_photo_manual/ with hdocs
```

## Quick Headless Examples

```bash
# Run headless OSchema binary RPC daemon
hphoto --server

# CLI pipeline
hphoto new demo.bphoto --width 640 --height 440 --demo
hphoto info demo.bphoto --json
hphoto convert demo.bphoto demo.psd
hphoto run demo.bphoto \
  --cmd layer.newAdjustmentLayer.vibrance --params '{"vibrance":30}' \
  --cmd filter.lens.vignette --params '{"strength":0.45}' \
  --out demo_graded.png
```

## Manual

The full engineering and user manual lives in [`docs/blood_photo_manual/`](docs/blood_photo_manual/).
