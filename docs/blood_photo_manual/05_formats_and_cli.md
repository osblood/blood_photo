# File Browser, Formats, and CLI Reference

`photo_io` detects formats by magic-byte sniffing first and filename extension second, enabling lossless round-trips for layered projects and fast conversion to web and print raster formats.

## Desktop File Browser & Save Safety

Both **Open (`⌘O`)** and **Save As / Export As (`⇧⌘S` / `⌥⇧⌘S`)** share a native PoraUI file browser with:

- **Places & Recent**: quick navigation to `Home`, `Desktop`, `Documents`, `Downloads`, and `Pictures`, plus the 5 most recently opened/saved files (persisted in `$PATH_VAR/hphoto_ui_recent.txt`).
- **Breadcrumbs & Parent Navigation**: clickable path breadcrumbs and an Up-One-Folder button.
- **Live Search**: instant filename filtering inside the current directory.
- **Format Tags & Overwrite Guard**: displays format badges (`BPHOTO`, `PSD`, `ORA`, `PNG`, `JPEG`, `QOI`, `TGA`, `PPM`, `BMP`, `WEBP`, `GIF`, `SVG`), warns in red when an export target already exists, and switches the primary button label to **Replace**.
- **Scale, Quality & Size Estimate**: Export As offers live `Scale %` (`25%`–`200%`), JPEG `Quality` (`10`–`100`), output pixel dimensions, and estimated byte size before writing.
- **Unsaved Work & Flat-File Protection**: opening a new document or demo while dirty triggers a `Save your changes?` prompt (`Don't Save` / `Cancel` / `Save…`). Pressing **Save (`⌘S`)** on a multi-layer document whose path is a flat format (such as `.png`) automatically opens **Save As** defaulting to `.bphoto` so layers are never silently discarded.

<!-- mdbooklet:image width="100%" align="center" caption="Export As file browser with Places sidebar, clickable breadcrumbs, format badges, Scale/Quality sliders, and live byte-size estimate" -->
![Export As file browser with Places, breadcrumbs, format selector, and live size estimate](img/export_modal_light.png)

## Supported Formats

| Format | Extension(s) | Access | Layered | Implementation |
|---|---|---|---|---|
| Blood Photo Project | `.bphoto`, `.pcraft` | Read / Write | Full (all kinds, masks, styles, adjustments) | ZIP + `manifest.json` + PNG streams |
| Photoshop Document | `.psd` | Read / Write | Names, order, opacity and blend modes. All layers become pixels, see below | Pure Blood binary PSD v1 codec (8BIM records, blend keys, PackBits RLE) |
| OpenRaster | `.ora` | Read / Write | Names, groups, opacity and blend modes. All layers become pixels, see below | ZIP + `stack.xml` + PNG layers + thumbnail |
| PNG | `.png` | Read / Write | Flat | Blood first-party `image` |
| JPEG | `.jpg`, `.jpeg` | Read / Write | Flat (configurable `--quality`) | Blood first-party `image` |
| BMP / GIF | `.bmp`, `.gif` | Read / Write | Flat | Blood first-party `image` |
| WebP | `.webp` | Read only | Flat | Blood first-party `image` |
| SVG | `.svg` | Read only | Rasterized on import | Blood first-party `svg` |
| Quite OK Image | `.qoi` | Read / Write | Flat (lossless RGBA) | Pure Blood QOI codec |
| Truevision TGA | `.tga` | Read / Write | Flat (24/32-bit) | Pure Blood TGA codec |
| Netpbm PPM | `.ppm`, `.pnm` | Read / Write | Flat (binary P6) | Pure Blood PPM codec |

### What PSD and ORA do not keep

In a `.psd` and in an `.ora` each layer is written as an ordinary picture:

- **Text and shapes** look the same, but you cannot edit them as text or shape any more.
- **Masks and layer styles** are drawn into the picture of their layer.
- **Adjustment layers do nothing any more.** Their layer is there, and it is empty. The file also holds one finished picture with the right colours, but who opens the layers sees the photo without the adjustments. `hphoto` does that too.

Keep your work as `.bphoto`. To give somebody the right colours, export a PNG.

## CLI Subcommands (`hphoto`)

### Inspect a document

```bash
hphoto info artwork.psd
hphoto info artwork.bphoto --json
```

### Convert between formats

```bash
hphoto convert poster.psd poster.ora
hphoto convert poster.bphoto preview.jpg --quality 88
hphoto convert raw.qoi lossless.png
```

### Create a new canvas or demo composition

```bash
hphoto new canvas.bphoto --width 1280 --height 720 --fill '#182030'
hphoto new demo.psd --width 640 --height 440 --demo
```

### Execute a command pipeline

Chain any number of `--cmd` / `--params` steps from the 103-command registry:

```bash
hphoto run photo.png \
  --cmd document.resize --params '{"width":800,"height":600,"resample":"bicubic"}' \
  --cmd layer.newAdjustmentLayer.vibrance --params '{"vibrance":30,"temperature":8}' \
  --cmd filter.lens.vignette --params '{"strength":0.4,"midpoint":0.35}' \
  --out graded.png
```

Add a Curves adjustment and an Unsharp Mask to the demo document, and export it to PNG:

```bash
hphoto new sunset.bphoto --width 640 --height 440 --demo
hphoto run sunset.bphoto \
  --cmd layer.newAdjustmentLayer.curves --params '{"lift":0.04,"mid":0.55,"gain":0.98}' \
  --cmd filter.sharpen.unsharpMask      --params '{"amount":90,"radius":1.5}' \
  --out sunset_final.png
```

### Batch process a directory

Write a JSON array of `ActionStep` objects (`grade.json`):

```json
[
  { "command": "adjust.autoContrast", "params": "{}" },
  { "command": "layer.newAdjustmentLayer.photoFilter", "params": "{\"color\":\"#ec8a00\",\"density\":20}" },
  { "command": "filter.sharpen.unsharpMask", "params": "{\"amount\":70,\"radius\":1.2}" }
]
```

Run it across every supported image in `./raw`:

```bash
hphoto batch --actions grade.json --in ./raw --out ./graded --format png
```
