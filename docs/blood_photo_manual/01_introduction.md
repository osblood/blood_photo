# Introduction

**Blood Photo** (`blood_photo`) is a native, non-destructive raster photo editor and headless imaging engine written in pure Blood (`0.0.28`), ported from [PhotoCraft](https://github.com/storytold/photocraft). It combines a layered compositing core, 34 Photoshop/Paint.NET blend modes, 17 live adjustment layers, 14 pixel and procedural filters, multi-format document I/O (including PSD, OpenRaster, and `.bphoto`), a 103-command JSON engine for agents and batch scripts, an OSchema binary RPC service, and a native GPU desktop studio built on BloodHeroUI (`poraui`).

![Blood Photo desktop studio in Light mode](img/editor_light.png)

## Two Binaries, One Engine

Blood Photo ships as two binaries built from the same pure Blood imaging libraries (`lib/photo_*`):

| Binary | Source | Purpose |
|---|---|---|
| `hphoto` | `server/` | Headless CLI (`info`, `convert`, `new`, `run`, `batch`, `commands`) and OSchema binary RPC daemon (`--server`, `--start`, `--stop`, `--status`, `--meta`) with zero GUI/GPU dependencies |
| `hphoto_ui` | `ui/` | Native GPU desktop photo studio with desktop menus, 23 tools, live parameter preview dialogs, Color Studio, Histogram, Layers & History, file browser, Command Palette, and Light/Dark theme persistence |

Both binaries execute edits through `photo_engine.execute(mut session, command_id, params_json)`, guaranteeing identical pixel output and history behavior across interactive desktop sessions, shell pipelines, and remote RPC calls.

![Blood Photo desktop studio in Dark mode](img/editor_dark.png)

## Quick Start

Build, install both binaries (`~/hero/bin/hphoto` and `~/hero/bin/hphoto_ui`), restart the background service, and open the desktop studio:

```bash
make run          # build & install hphoto + hphoto_ui, restart daemon, launch desktop window
make ui-run       # build and launch the local target/hphoto_ui window directly
```

You can also open any supported image or layered document directly from the command line:

```bash
hphoto_ui path/to/artwork.psd
```

Run headless verification and CLI pipelines without a display:

```bash
make test-libs    # pure Blood library unit tests (17 tests)
make test-server  # OSchema binary RPC domain tests
make test-app     # hostless PoraUI harness tests (14 workflows)
hphoto commands   # list all 103 registered engine commands
```

Create a layered demo document, apply a Curves adjustment and Unsharp Mask, and export to PNG headlessly:

```bash
hphoto new sunset.bphoto --width 640 --height 440 --demo
hphoto run sunset.bphoto \
  --cmd layer.newAdjustmentLayer.curves --params '{"lift":0.04,"mid":0.55,"gain":0.98}' \
  --cmd filter.sharpen.unsharpMask      --params '{"amount":90,"radius":1.5}' \
  --out sunset_final.png
```
