# Introduction

**Blood Photo** (`blood_photo`) is a native Blood GPU photo editing studio and headless imaging engine written in pure Blood (`0.0.29`), inspired by Adobe Photoshop, Affinity Photo, and GIMP. It combines a non-destructive layered compositing core, 34 industry-standard blend modes, 17 live adjustment layers, 14 pixel and procedural filters, multi-format document I/O (including PSD, OpenRaster, WebP import, and `.bphoto`), a 103-command JSON engine for agents and batch scripts, an OSchema binary RPC service, and a native GPU desktop studio built on BloodHeroUI (`poraui`).

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hphoto` is one of them.

<!-- mdbooklet:image width="100%" align="center" caption="Blood Photo desktop studio in Light mode showing the 7-layer Sunset Coast composition and live Curves inspector" -->
![Blood Photo desktop studio in Light mode](img/editor_light.png)

## Two Binaries, One Engine

Blood Photo ships as two binaries built from the same pure Blood imaging libraries (`lib/photo_*`):

| Binary | Source | Purpose |
|---|---|---|
| `hphoto` | `server/` | Headless CLI (`info`, `convert`, `new`, `run`, `batch`, `commands`) and OSchema binary RPC daemon (`--server`, `--start`, `--stop`, `--status`, `--meta`) with zero GUI/GPU dependencies |
| `hphoto_ui` | `ui/` | Native GPU desktop photo studio with desktop menus, 23 tools, live parameter preview dialogs, Color Studio, Histogram, Layers & History, file browser, Command Palette, and Light/Dark theme persistence |

Both binaries execute edits through `photo_engine.execute(mut session, command_id, params_json)`, guaranteeing identical pixel output and undo history across interactive desktop sessions, shell pipelines, and remote RPC calls.

```chart
type  = "bar"
title = "Blood Photo Engine Capabilities"
x     = ["Commands", "Blend Modes", "Tools", "Adjustments", "Filters", "Formats", "Layer Styles"]

[[series]]
name = "Count"
data = [103, 34, 23, 17, 14, 12, 7]
```

<!-- mdbooklet:image width="100%" align="center" caption="Blood Photo desktop studio in Dark mode with persistent appearance preference" -->
![Blood Photo desktop studio in Dark mode](img/editor_dark.png)

## Quick Start

Build, install both binaries (`~/hero/bin/hphoto` and `~/hero/bin/hphoto_ui`), restart the background service, and open the desktop studio:

```bash
make install      # build & install hphoto + hphoto_ui into ~/hero/bin
make run          # install both binaries, restart hphoto daemon, launch desktop window
make ui-run       # build and launch the local target/hphoto_ui window directly
```

Once installed, launch the desktop studio directly from any terminal with an optional photo or layered document:

```bash
hphoto_ui                        # opens the built-in 7-layer Sunset Coast demo
hphoto_ui path/to/artwork.psd    # opens a PSD, ORA, .bphoto, PNG, JPEG, or WebP file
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
