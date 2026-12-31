# Introduction

**Blood Photo** (`blood_photo`, installed as `hphoto`) is a native, non-destructive raster photo editor and headless imaging engine written in pure Blood (`0.0.28`), ported from [PhotoCraft](https://github.com/storytold/photocraft). It combines a layered compositing core, 34 Photoshop/Paint.NET blend modes, 17 live adjustment layers, fast pixel filters, multi-format document I/O (including PSD, OpenRaster, and `.bphoto`), a JSON-driven command engine for agents and batch scripts, and a native GPU desktop interface built on BloodHeroUI (`poraui`).

## What Ships in One Binary

The single `hphoto` binary runs both the interactive desktop editor and all headless CLI operations without a browser, Electron shell, or external runtime.

| Mode | Entry Command | Purpose |
|---|---|---|
| Desktop Editor | `hphoto [FILE]` | Native GPU photo editor with Layers, Adjustments, Filters, Histogram, and Swatches |
| Headless Inspection | `hphoto info <FILE> [--json]` | Inspect image dimensions, DPI, and layer metadata |
| Format Conversion | `hphoto convert <IN> <OUT>` | Convert between flat raster and layered document formats |
| Document Creation | `hphoto new <OUT> [--demo]` | Create blank canvases or layered demo compositions |
| Command Pipeline | `hphoto run <IN> --cmd ... --out <OUT>` | Execute non-destructive edits and filters headlessly |
| Batch Processor | `hphoto batch --actions <JSON> --in <DIR> --out <DIR>` | Apply a JSON action list across an entire folder |
| Visual Snapshots | `hphoto --scene <NAME> --snap <PNG>` | Capture deterministic offscreen UI screenshots in light/dark themes |
| Live Debug Socket | `hphoto --debug <NAME>` | Inspect and automate the running window via `ui_debug` |

## Quick Start

Build, test, and install `hphoto` from the repository root:

```bash
make check       # type-check, lint, and run all library + UI harness tests
make install     # compile and atomically install hphoto into ~/hero/bin
hphoto commands  # list all 103 registered engine commands
```

Create a layered demo document, apply a Curves adjustment and Unsharp Mask, and export to PNG:

```bash
hphoto new sunset.bphoto --width 640 --height 440 --demo
hphoto run sunset.bphoto \
  --cmd layer.newAdjustmentLayer.curves --params '{"lift":0.04,"mid":0.55,"gain":0.98}' \
  --cmd filter.sharpen.unsharpMask      --params '{"amount":90,"radius":1.5}' \
  --out sunset_final.png
```
