# File Formats and CLI Reference

`photo_io` detects formats by magic-byte sniffing first and filename extension second, allowing seamless conversion between flat raster images and layered project archives.

## Supported Formats

| Format | Extension(s) | Read | Write | Layered | Implementation |
|---|---|---|---|---|---|
| Blood Photo Project | `.bphoto`, `.pcraft` | Yes | Yes | Full (all kinds, masks, styles, adjustments) | ZIP + `manifest.json` + PNG streams |
| Photoshop Document | `.psd` | Yes | Yes | Yes (8BIM records, blend keys, PackBits RLE) | Pure Blood binary PSD v1 codec |
| OpenRaster | `.ora` | Yes | Yes | Yes (layers, groups, blend ops, thumbnail) | ZIP + `stack.xml` + PNG layers |
| PNG | `.png` | Yes | Yes | Flat | Blood first-party `image` |
| JPEG | `.jpg`, `.jpeg` | Yes | Yes | Flat (configurable `--quality`) | Blood first-party `image` |
| BMP / GIF | `.bmp`, `.gif` | Yes | Yes | Flat | Blood first-party `image` |
| WebP | `.webp` | Yes | — | Flat | Blood first-party `image` |
| SVG | `.svg` | Yes | — | Rasterized on import | Blood first-party `svg` |
| Quite OK Image | `.qoi` | Yes | Yes | Flat (lossless RGBA) | Pure Blood QOI codec |
| Truevision TGA | `.tga` | Yes | Yes | Flat (24/32-bit) | Pure Blood TGA codec |
| Netpbm PPM | `.ppm`, `.pnm` | Yes | Yes | Flat (binary P6) | Pure Blood PPM codec |

## CLI Subcommands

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
