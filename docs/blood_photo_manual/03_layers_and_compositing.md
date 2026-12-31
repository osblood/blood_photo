# Layers, Tools, and Compositing

Blood Photo evaluates documents non-destructively from bottom to top. Original pixel layers, vector shapes, gradients, text, masks, adjustment layers, and layer styles remain editable until explicitly rasterized, flattened, or exported to a flat raster format.

## Layer Kinds

Every `photo_doc.Layer` carries visibility, opacity (`0.0..=1.0`), fill opacity, blend mode, lock flag, clipping mask flag, pixel offset, optional `LayerMask`, and live `LayerStyles`.

| Kind | Representation | Live Inspector Controls (`Props` Tab) |
|---|---|---|
| `Pixel` | `photo_raster.Surface` | Rename, Fill Opacity, Offset nudge (`Left`/`Up`/`Down`/`Right`), Lock, Clip Mask, Mask controls, Styles |
| `Group` | `children: Vec<Layer>` | Supports `PassThrough` or isolated compositing with group mask and styles |
| `Adjustment` | `photo_doc.Adjustment` | Context-aware live sliders for Curves, Vibrance, Levels, Brightness/Contrast, Exposure, Hue/Saturation, Photo Filter, Posterize, Threshold, Shadows/Highlights |
| `Fill` | `Solid` or `Gradient` | Gradient angle, style cycle (`Linear`, `Radial`, `Diamond`, `Reflected`, `Angle`), Reverse, `FG -> BG` conversion |
| `Shape` | `photo_doc.VectorShape` | Anti-aliased SDF Rect/Rounded Rect, Ellipse, Polygon, Star, or Line; live Stroke Width, Corner Radius, `Fill = FG`, `Stroke = FG` |
| `Text` | `photo_doc.TextLayerData` | Live text field, Font Size, Bold toggle, `Use FG Color`, Position X/Y sliders |

## Blend Modes

`photo_color.BlendMode` implements 34 industry-standard blend modes (28 Photoshop + 6 Paint.NET) following ISO 32000-2 and Photoshop formulas, with canonical keys, labels, SVG/ORA mappings, and 4-byte PSD `8BIM` keys. Click the blend mode button at the top of the **Layers** panel to pick any mode from the scrollable blend popover.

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

`photo_doc.LayerStyles` attaches non-destructive effects that update automatically whenever layer pixels, shapes, or text change. Open the **Layer Style** modal from `Layer > Layer Style…` or the `Styles...` button in the `Props` tab.

<!-- mdbooklet:image width="100%" align="center" caption="Layer Style modal with live controls for Drop Shadow, Inner Shadow, Outer Glow, Inner Glow, Stroke, Color Overlay, Bevel & Emboss, and Copy/Paste Style" -->
![Layer Styles modal with live effects and Copy/Paste](img/styles_modal_light.png)

All 7 effects are controllable live with master enable/disable and **Copy Style / Paste Style** across layers:

- **Drop Shadow & Inner Shadow**: configurable distance, blur radius, and opacity.
- **Outer Glow & Inner Glow**: configurable glow blur radius and opacity.
- **Stroke Outline**: configurable pixel width around non-transparent alpha.
- **Color Overlay**: alpha-clipped color wash with opacity slider and `Use FG Color`.
- **Bevel & Emboss**: configurable depth for sculpted highlights and shadows.

## Tools, Selections, and Canvas Gestures

The left tool rail houses 23 tools (automatically switching to a compact 2-column rail when the window height is under `815 px`) plus live Foreground/Background color swatches and a Swap button.

- **Move (`V`)**: drags the active movable layer live on canvas (or auto-picks the topmost non-transparent layer under the pointer when an adjustment layer is selected) and commits a single `layer.translate` undo step on release.
- **Selections (`M`, `⇧M`, `L`, `W`)**: Rectangular Marquee, Elliptical Marquee, freehand Polygonal Lasso, and Magic Wand with `New`, `Add`, `Subtract`, and `Intersect` boolean modes, tolerance slider, and `Select` menu refinements (`Feather`, `Expand`, `Contract`, `Border`, `Inverse`, `Layer Pixels`).
- **Painting & Retouching (`B`, `E`, `S`, `O`, `⇧O`, `R`, `⇧R`, `Y`, `N`)**: Brush, Eraser, Clone Stamp (first click sets clone source, subsequent strokes copy with persistent offset), Dodge, Burn, Blur, Sharpen, Sponge, and Line. Freehand strokes render a real-time overlay and brush ring cursor on canvas and commit every bend in one undo step.
- **Fill, Gradient & Eyedropper (`G`, `⇧G`, `I`)**: Paint Bucket flood fill with tolerance, Linear/Radial FG-to-BG Gradient drag, and live Eyedropper color sampling.
- **Crop (`C`)**: drag a crop rectangle with dimmed outside overlay; press `Enter` (or `Apply Crop`) to crop, or `Esc` to cancel.
- **Type & Shapes (`T`, `U`, `⇧U`)**: click with Type to place a new text layer via modal, or drag Rectangle/Ellipse vector shape layers.
- **Navigation (`H`, `Z`)**: Hand drag panning, Zoom click-to-zoom, mouse wheel panning, and `⌘`/`⌥` + wheel zooming around the viewport center.
