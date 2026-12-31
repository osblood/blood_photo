# Adjustments & Filters Commands

This page documents all 40 commands across the `adjustment` (20) and `filter` (20) categories. Non-destructive adjustment layers (`layer.newAdjustmentLayer.*`) append a live layer at the top of the stack; direct pixel adjustments (`adjust.*`) and filters (`filter.*`) operate on the active pixel layer (or the nearest unlocked pixel layer below an adjustment layer) and respect the active selection mask.

## Live Adjustment Layer Commands (`layer.newAdjustmentLayer.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `layer.newAdjustmentLayer.brightnessContrast` | `brightness` (0.0), `contrast` (0.0) | Add Brightness/Contrast adjustment layer |
| `layer.newAdjustmentLayer.levels` | `in_black` (0.0), `in_white` (1.0), `gamma` (1.0), `out_black` (0.0), `out_white` (1.0) | Add Master Levels adjustment layer |
| `layer.newAdjustmentLayer.curves` | `lift` (0.0), `mid` (0.5), `gain` (1.0) | Add 3-point Master Curves adjustment layer (`0.0..1.0`) |
| `layer.newAdjustmentLayer.exposure` | `exposure` (0.0), `offset` (0.0), `gamma` (1.0) | Add Exposure, Offset, and Gamma correction layer |
| `layer.newAdjustmentLayer.vibrance` | `vibrance` (25.0), `saturation` (0.0), `temperature` (0.0), `tint` (0.0) | Add Vibrance, Saturation, Temperature, and Tint adjustment layer |
| `layer.newAdjustmentLayer.hueSaturation` | `hue` (0.0), `saturation` (0.0), `lightness` (0.0), `colorize` (`false`) | Add Hue/Saturation/Lightness adjustment layer |
| `layer.newAdjustmentLayer.blackAndWhite` | `reds` (40.0), `greens` (40.0), `blues` (20.0) | Add channel-weighted Black & White monochrome conversion layer |
| `layer.newAdjustmentLayer.photoFilter` | `color` (`"#ec8a00"`), `density` (25.0) | Add Photo Filter color wash adjustment layer |
| `layer.newAdjustmentLayer.invert` | `{}` | Add live Invert adjustment layer |
| `layer.newAdjustmentLayer.posterize` | `levels` (`2..255`, default `4`) | Add Posterize tonal quantization adjustment layer |
| `layer.newAdjustmentLayer.threshold` | `level` (`0..255`, default `128`) | Add binary Threshold adjustment layer |
| `layer.newAdjustmentLayer.colorBalance` | `cyan_red` (0.0), `magenta_green` (0.0), `yellow_blue` (0.0) | Add Midtone Color Balance adjustment layer |
| `layer.newAdjustmentLayer.channelMixer` | `red` (40.0), `green` (40.0), `blue` (20.0) | Add monochrome Channel Mixer adjustment layer (percentage weights) |
| `layer.newAdjustmentLayer.gradientMap` | `from` (bg color), `to` (fg color) | Add Gradient Map tonal remap layer from shadows (`from`) to highlights (`to`) |
| `layer.newAdjustmentLayer.shadowsHighlights` | `shadows` (35.0), `highlights` (0.0) | Add Shadows/Highlights recovery adjustment layer |

## Direct Pixel Adjustment Commands (`adjust.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `adjust.autoContrast` | `{}` | Stretch luminance contrast automatically on the active pixel layer |
| `adjust.autoTone` | `{}` | Stretch per-channel RGB levels automatically on the active pixel layer |
| `adjust.equalize` | `{}` | Apply histogram equalization to the active pixel layer |
| `adjust.desaturate` | `{}` | Convert the active pixel layer to Rec. 601 grayscale in place |
| `adjust.invert` | `{}` | Invert RGB channels of the active pixel layer in place |

## Filter Commands (`filter.*`)

### Blur & Sharpen

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `filter.blur.gaussian` | `radius` (4.0) | Separable Gaussian blur |
| `filter.blur.box` | `radius` (3) | Fast uniform box blur |
| `filter.blur.motion` | `angle` (0.0), `distance` (8) | Directional motion blur along `angle` degrees |
| `filter.blur.radial` | `amount` (`0..100`, default `20.0`) | Radial zoom blur radiating from the image center |
| `filter.sharpen.unsharpMask` | `amount` (100.0), `radius` (2.0), `threshold` (`0..255`, default `0`) | Unsharp Mask edge sharpening |

### Noise, Stylize, Pixelate & Other

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `filter.noise.add` | `amount` (12.0), `monochrome` (`true`), `seed` (1) | Add deterministic film grain or color noise |
| `filter.noise.median` | `radius` (`1..8`, default `1`) | Median rank filter for impulse noise reduction |
| `filter.other.highPass` | `radius` (4.0) | High Pass frequency separation filter |
| `filter.other.maximum` | `radius` (`1..8`, default `1`) | Morphological dilation spreading bright regions |
| `filter.other.minimum` | `radius` (`1..8`, default `1`) | Morphological erosion spreading dark regions |
| `filter.stylize.findEdges` | `{}` | Sobel gradient edge detection |
| `filter.stylize.emboss` | `angle` (135.0), `height` (2.0), `amount` (100.0) | Directional relief emboss |
| `filter.stylize.solarize` | `{}` | Sabatier solarization inverting channel values above 127 |
| `filter.pixelate.mosaic` | `cell_size` (8) | Square mosaic pixelation |

### Lens, Distort & Render

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `filter.lens.vignette` | `strength` (0.5), `midpoint` (0.35) | Optical corner darkening vignette |
| `filter.lens.chromaticAberration` | `shift` (4.0) | Radial red/blue lateral chromatic aberration |
| `filter.distort.twirl` | `angle` (120.0) | Swirl distortion around the canvas center |
| `filter.distort.wave` | `amplitude` (6.0), `wavelength` (24.0) | Sinusoidal wave displacement |
| `filter.distort.pinch` | `amount` (`-100..100`, default `40.0`) | Pinch (positive) or bulge (negative) distortion |
| `filter.render.clouds` | `scale` (32.0), `seed` (1) | Procedural Perlin fBm clouds using the session FG and BG colors |

## Grade & Sharpen Pipeline Example

```bash
hphoto run raw_landscape.jpg \
  --cmd layer.newAdjustmentLayer.shadowsHighlights --params '{"shadows":30,"highlights":12}' \
  --cmd layer.newAdjustmentLayer.curves            --params '{"lift":0.03,"mid":0.54,"gain":0.98}' \
  --cmd layer.newAdjustmentLayer.vibrance          --params '{"vibrance":22,"temperature":6}' \
  --cmd filter.sharpen.unsharpMask                 --params '{"amount":90,"radius":1.5,"threshold":2}' \
  --cmd filter.lens.vignette                       --params '{"strength":0.35,"midpoint":0.45}' \
  --out graded_landscape.png
```
