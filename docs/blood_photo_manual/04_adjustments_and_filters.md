# Adjustments and Filters

Blood Photo ships 17 non-destructive adjustment types, 3 automatic tone analyzers, and 14 pixel/procedural filters. Adjustments can live on dedicated Adjustment Layers (with optional masks and clipping) or run directly on pixel buffers.

## Non-Destructive Adjustments

| Adjustment | Key Parameters | Implementation |
|---|---|---|
| Brightness/Contrast | `brightness`, `contrast` | Smooth contrast curve around mid-gray (`0.5`) |
| Levels | `master`, `red`, `green`, `blue` | Black/white input clamping, gamma midtone, output remapping |
| Curves | `master`, `red`, `green`, `blue` knots | 256-entry LUT built from Blood's monotonic `color.Curve` spline |
| Exposure | `exposure` (stops), `offset`, `gamma` | `2^exposure` stop multiplier + offset + gamma transfer |
| Vibrance | `vibrance`, `saturation`, `temperature`, `tint` | Saturation-weighted chroma boost plus warm/cool & green/magenta balance |
| Hue/Saturation | `hue`, `saturation`, `lightness`, `colorize` | Full HSL transform with optional monotone colorize |
| Color Balance | Shadows/Midtones/Highlights C-R, M-G, Y-B | Tonal-range weighted RGB shifts with optional luminosity preservation |
| Black & White | 6 hue weights (`reds`..`magentas`), `tint` | Hue-interpolated grayscale mix with optional sepia/custom tint |
| Photo Filter | `color`, `density`, `preserve_luminosity` | Optical warming/cooling filter wash |
| Channel Mixer | 3x3 matrix + offsets, `monochrome` | Linear RGB channel cross-mixing |
| Color Lookup | `.cube` 3D LUT text, `intensity` | Parsed and tetrahedral-sampled via Blood's `color.CubeLut` |
| Invert / Desaturate | none | Channel complement / Rec.709 luminance desaturation |
| Posterize / Threshold | `levels` (2..255) / `level` (0..255) | Uniform quantization / binary luma threshold |
| Gradient Map | `stops`, `reverse` | Maps pixel luminance onto arbitrary color stops |
| Shadows/Highlights | `shadows`, `highlights` | Quadratic shadow recovery and highlight roll-off |

In addition, `adjust.autoTone`, `adjust.autoContrast`, and `adjust.equalize` analyze the 256-bin histogram to stretch dynamic range or equalize luminance via its cumulative distribution function.

## Pixel and Procedural Filters

All pixel filters automatically respect the active `SelectionMask` when one is present, blending filtered pixels smoothly across feathered selection edges.

| Category | Filter | Command ID |
|---|---|---|
| Blur | Fast 3-pass separable Gaussian Blur | `filter.blur.gaussian` |
| Blur | Running-sum Box Blur | `filter.blur.box` |
| Blur | Directional Motion Blur | `filter.blur.motion` |
| Sharpen | Unsharp Mask (`amount`, `radius`, `threshold`) | `filter.sharpen.unsharpMask` |
| Other | High Pass (128-centered detail extraction) | `filter.other.highPass` |
| Stylize | Sobel Find Edges | `filter.stylize.findEdges` |
| Stylize | Directional Emboss | `filter.stylize.emboss` |
| Pixelate | Block Mosaic | `filter.pixelate.mosaic` |
| Noise | Deterministic Monochrome/Color Film Grain | `filter.noise.add` |
| Lens | Smoothstep Corner Vignette | `filter.lens.vignette` |
| Lens | Radial Chromatic Aberration | `filter.lens.chromaticAberration` |
| Distort | Center Twirl & Sinusoidal Wave | `filter.distort.twirl`, `filter.distort.wave` |
| Render | Perlin fBm Clouds (via Blood `noise`) | `filter.render.clouds` |
