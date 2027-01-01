# Adjustments, Filters, and Live Previews

Blood Photo ships 17 non-destructive adjustment types, 3 automatic tone analyzers, 3 multi-step preset actions, and 20 pixel/procedural filters. Adjustments can live on dedicated Adjustment Layers (with optional masks and clipping) or run directly on pixel buffers.

## Live Preview Parameter Dialogs

When you choose a parameterized adjustment or filter from the **Adjust** tab, **Filter** tab, **Image / Filter / Select** menus, or the **Command Palette (`⌘K`)**, Blood Photo opens a non-dimmed parameter dialog over the canvas. Adjusting any slider re-renders a trial composite onto the canvas immediately—without mutating your document or history—until you click **OK**. Clicking **Cancel** restores the canvas cleanly with zero history pollution.

<!-- mdbooklet:image width="100%" align="center" caption="Non-dimmed Gaussian Blur parameter dialog rendering a real-time trial preview directly on the canvas" -->
![Live Gaussian Blur preview dialog over the canvas](img/filter_dialog_light.png)

## Non-Destructive Adjustments

| Adjustment | Key Parameters | Implementation |
|---|---|---|
| Brightness / Contrast | `brightness`, `contrast` | Smooth contrast curve around mid-gray (`0.5`) |
| Levels | `in_black`, `gamma`, `in_white` | Black/white input clamping, gamma midtone, output remapping |
| Curves | `lift`, `mid`, `gain` / channel knots | 256-entry LUT built from Blood's monotonic `color.Curve` spline |
| Exposure | `exposure` (stops), `offset`, `gamma` | `2^exposure` stop multiplier + offset + gamma transfer |
| Vibrance | `vibrance`, `saturation`, `temperature`, `tint` | Saturation-weighted chroma boost plus warm/cool & green/magenta balance |
| Hue/Saturation | `hue`, `saturation`, `lightness`, `colorize` | Full HSL transform with optional monotone colorize |
| Color Balance | `cyan_red`, `magenta_green`, `yellow_blue` | Tonal-range weighted RGB shifts with optional luminosity preservation |
| Black & White | `reds`, `greens`, `blues` (+ 6-hue weights), `tint` | Hue-interpolated grayscale mix with optional sepia/custom tint |
| Photo Filter | `color`, `density`, `preserve_luminosity` | Optical warming/cooling filter wash |
| Channel Mixer | `red`, `green`, `blue` / 3x3 matrix, `monochrome` | Linear RGB channel cross-mixing |
| Color Lookup | `.cube` 3D LUT text, `intensity` | Parsed and tetrahedral-sampled via Blood's `color.CubeLut` |
| Invert / Desaturate | none | Channel complement / Rec.709 luminance desaturation |
| Posterize / Threshold | `levels` (2..32) / `level` (0..255) | Uniform quantization / binary luma threshold |
| Gradient Map | `stops`, `reverse` | Maps pixel luminance onto arbitrary color stops |
| Shadows / Highlights | `shadows`, `highlights` | Quadratic shadow recovery and highlight roll-off |

## Histogram, Auto Corrections, and Preset Actions

The **Hist** tab displays a live 32-bucket RGB + Luminance area chart alongside **Mean**, **StdDev**, and **Median** luminance readouts and one-click **Auto Tone** and **Equalize** buttons.

<!-- mdbooklet:image width="100%" align="center" caption="Live RGB and Luminance Histogram tab with Mean, StdDev, and Median readouts plus one-click Auto Tone and Equalize" -->
![RGB and Luminance Histogram tab with statistics](img/adjustments_light.png)

In addition to `adjust.autoTone`, `adjust.autoContrast`, and `adjust.equalize`, the **Adjust** tab provides three multi-step preset actions:

- **Cinematic**: adds Vibrance (`+24`, Temperature `+12`), an S-Curve adjustment layer, and a subtle lens Vignette.
- **Noir Grade**: adds a Black & White adjustment layer paired with punchy Levels (`0.08`–`0.92`).
- **Duotone**: maps document luminance across a BG-to-FG Gradient Map adjustment layer.

## Pixel and Procedural Filters

All pixel filters respect the active `SelectionMask` when one is present, blending filtered pixels smoothly across feathered selection edges.

A filter changes the pixels of the layer itself. It is not a layer on top, as an adjustment layer is. You can undo it, but not turn it down later. To keep the original, filter a copy of the layer (`⌘J`).

| Category | Filter | Command ID |
|---|---|---|
| Blur | Fast 3-pass separable Gaussian Blur | `filter.blur.gaussian` |
| Blur | Running-sum Box Blur | `filter.blur.box` |
| Blur | Directional Motion Blur | `filter.blur.motion` |
| Blur | Radial Blur | `filter.blur.radial` |
| Sharpen | Unsharp Mask (`amount`, `radius`, `threshold`) | `filter.sharpen.unsharpMask` |
| Other | High Pass (128-centered detail extraction) | `filter.other.highPass` |
| Noise | Deterministic Monochrome/Color Film Grain | `filter.noise.add` |
| Noise / Other | Median, Maximum, Minimum | `filter.noise.median`, `filter.other.maximum`, `filter.other.minimum` |
| Stylize | Sobel Find Edges, Directional Emboss, Solarize | `filter.stylize.findEdges`, `filter.stylize.emboss`, `filter.stylize.solarize` |
| Pixelate | Block Mosaic | `filter.pixelate.mosaic` |
| Lens | Smoothstep Vignette & Radial Chromatic Aberration | `filter.lens.vignette`, `filter.lens.chromaticAberration` |
| Distort | Center Twirl, Sinusoidal Wave, Pinch | `filter.distort.twirl`, `filter.distort.wave`, `filter.distort.pinch` |
| Render | Perlin fBm Clouds (via Blood `noise`) | `filter.render.clouds` |
