# Layers, Selections, and Compositing

Blood Photo evaluates documents non-destructively from bottom to top. Original pixel layers, vector shapes, gradients, text, masks, and adjustment layers remain editable until explicitly flattened or exported to a flat raster format.

## Layer Kinds

Every `photo_doc.Layer` carries visibility, opacity (`0.0..=1.0`), fill opacity, blend mode, clipping mask flag, pixel offset, optional `LayerMask`, and live `LayerStyles`.

| Kind | Representation | Notes |
|---|---|---|
| `Pixel` | `photo_raster.Surface` | Straight-alpha RGBA8 pixel buffer with arbitrary offset |
| `Group` | `children: Vec<Layer>` | Supports `PassThrough` or isolated compositing with group mask and styles |
| `Adjustment` | `photo_doc.Adjustment` | Modifies the composite below (or clipped base layer) non-destructively |
| `Fill` | `Solid` or `Gradient` | Resolution-independent solid color or 5 gradient styles (Linear, Radial, Angle, Reflected, Diamond) |
| `Shape` | `photo_doc.VectorShape` | Anti-aliased SDF Rectangle, Rounded Rect, Ellipse, Polygon, Star, or Line with fill and stroke |
| `Text` | `photo_doc.TextLayerData` | Editable headline and caption layer with built-in crisp bitmap rasterizer for headless fidelity |

## Blend Modes

`photo_color.BlendMode` implements all 34 PhotoCraft modes (28 Photoshop + 6 Paint.NET) following ISO 32000-2 and Photoshop formulas, with canonical keys, labels, SVG/ORA mappings, and 4-byte PSD `8BIM` keys.

| Group | Modes |
|---|---|
| Normal | `PassThrough` (groups), `Normal`, `Dissolve` |
| Darken | `Darken`, `Multiply`, `ColorBurn`, `LinearBurn`, `DarkerColor` |
| Lighten | `Lighten`, `Screen`, `ColorDodge`, `LinearDodge`, `LighterColor` |
| Contrast | `Overlay`, `SoftLight`, `HardLight`, `VividLight`, `LinearLight`, `PinLight`, `HardMix` |
| Inversion | `Difference`, `Exclusion`, `Subtract`, `Divide` |
| Component (HSL) | `Hue`, `Saturation`, `Color`, `Luminosity` |
| Paint.NET | `Reflect`, `Glow`, `Negation`, `Xor`, `PaintNetColorBurn`, `PaintNetColorDodge` |

## Live Layer Styles

`photo_doc.LayerStyles` attaches non-destructive effects that update automatically whenever layer pixels or shapes change:

- **Drop Shadow & Outer Glow**: alpha-silhouette offset and fast separable Gaussian blur composited behind the layer.
- **Outside/Center Stroke**: radial dilation outline around non-transparent alpha.
- **Color Overlay**: alpha-clipped color wash with selectable blend mode and opacity.
- **Inner Shadow, Inner Glow, Bevel & Emboss**: modeled on `LayerStyles` and preserved cleanly in `.bphoto` archives.

## Selection Masks and Painting

`photo_raster.SelectionMask` stores an 8-bit coverage mask supporting `Replace`, `Add`, `Subtract`, and `Intersect` boolean combinations:

- **Tools**: rectangular marquee, anti-aliased elliptical marquee, even-odd polygonal lasso, and contiguous/global Magic Wand flood selection with configurable tolerance.
- **Refinements**: separable multi-pass `feather`, morphological `expand` / `contract`, `invert`, `clear`, and tight bounding-box computation.
- **Brush Engine**: `photo_compose.paint_stroke` replays deterministic spaced brush dabs with configurable radius, hardness, opacity, flow, blend mode, and selection clipping across `Paint`, `Eraser`, `Dodge`, and `Burn` modes, alongside `flood_fill` and box-averaged `sample_eyedropper`.
