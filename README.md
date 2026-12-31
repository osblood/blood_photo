# Blood Photo (`blood_photo` / `hphoto`)

**Native non-destructive raster photo editor and headless imaging engine written in pure Blood (`0.0.28`), ported from [PhotoCraft](https://github.com/storytold/photocraft).**

One native binary (`hphoto`) provides:
- **Non-destructive layered compositor**: Pixel, Group (PassThrough & isolated), Adjustment, Fill (Solid & 5 Gradients), anti-aliased SDF Vector Shapes, and Type layers, with pixel masks, clipping masks, live Layer Styles (Drop Shadow, Outer Glow, Stroke, Color Overlay), and all **34 PhotoCraft blend modes** (28 Photoshop + 6 Paint.NET).
- **17 live adjustment types & 14 pixel/procedural filters**: Brightness/Contrast, Levels, monotonic spline Curves, Exposure, Vibrance/Temperature/Tint, Hue/Saturation, Color Balance, Black & White, Photo Filter, Channel Mixer, 3D `.cube` Color Lookup, Invert, Posterize, Threshold, Gradient Map, Shadows/Highlights, Desaturate, Auto Tone/Contrast, Equalize, fast 3-pass separable Gaussian Blur, Motion Blur, Unsharp Mask, High Pass, Sobel Find Edges, Emboss, Mosaic, Film Grain, Vignette, Twirl, Wave, Chromatic Aberration, and Perlin fBm Clouds.
- **Multi-format I/O**: `.bphoto` lossless layered archive, Photoshop **`.psd`** (8BIM records + PackBits RLE), OpenRaster **`.ora`**, PNG, JPEG, BMP, GIF, WebP, SVG import, QOI, TGA, and PPM.
- **Agent & CLI command engine**: 61 JSON-parameterized commands powering `hphoto run`, `hphoto batch`, `hphoto convert`, `hphoto info`, `hphoto new`, and the desktop UI identically.
- **Native GPU desktop editor**: Built on BloodHeroUI (`poraui`) with live GPU canvas upload (`ui_debug.Wish`), Light/Dark themes, headless `poraui.capture` scenes, and hostless `poraui.scene.Harness` tests.

## Build, Test, and Install

```bash
make check       # type-check, lint, library tests, and PoraUI UI harness tests
make install     # build and install hphoto into ~/hero/bin
make snap        # capture and verify 8 headless dark/light QA screenshots in target/snaps/
make docs-build  # build the manual in docs/blood_photo_manual/ with hdocs
```

## Quick CLI Examples

```bash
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
