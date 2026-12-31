# Document, Layer & Mask Commands

This page documents all 39 commands across the `document` (10), `layer` (26), and `style` (3) categories. All color parameters accept `#RGB`, `#RRGGBB`, or `#RRGGBBAA` hex strings and default to the session's foreground or background color when omitted.

## Document Commands (`document.*`)

Canvas transforms (`resize`, `rotate`, `flip`) operate on every layer and mask individually, preserving the layer stack. Framing commands (`crop`, `cropToSelection`, `trim`, `canvasSize`) shift layer offsets without resampling, keeping shapes, text, and off-canvas pixels editable.

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `document.new` | `width` (512), `height` (512), `name` (`"Untitled"`), `fill` (`"#ffffff"`) | Create a new document filled with a solid background color |
| `document.info` | `{}` | Inspect document name, dimensions, DPI, and layer stack (returned in `data_json`) |
| `document.resize` | `width`, `height`, `resample` (`"nearest"` \| `"bilinear"` \| `"bicubic"`, default `"bilinear"`) | Resample document and all layers to new pixel dimensions |
| `document.crop` | `x` (0), `y` (0), `width`, `height` | Crop document to the specified rectangle without resampling |
| `document.cropToSelection` | `{}` | Crop document to the bounding box of the active selection |
| `document.trim` | `{}` | Trim fully transparent outer borders around the composite image |
| `document.canvasSize` | `width`, `height` | Resize canvas around its center without scaling layer content |
| `document.rotate` | `angle` (`90`, `180`, `270`, `-90`, `-180`; default `90`) | Rotate the entire document and all layers by 90°, 180°, or 270° |
| `document.flip` | `axis` (`"horizontal"` \| `"vertical"`, default `"horizontal"`) | Flip the entire document horizontally or vertically |
| `document.flatten` | `{}` | Composite all visible layers into a single pixel layer |

### Document Examples

```bash
hphoto run photo.png \
  --cmd document.crop   --params '{"x":40,"y":20,"width":1200,"height":800}' \
  --cmd document.resize --params '{"width":600,"height":400,"resample":"bicubic"}' \
  --out thumb.png
```

## Layer Stack & Creation Commands (`layer.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `layer.new` | `name`, `color` (optional `#RRGGBB`) | Add a transparent or solid-filled pixel layer |
| `layer.duplicate` | `index` (default active layer) | Duplicate the active or indexed layer |
| `layer.delete` | `index` (default active layer) | Delete the active or indexed layer |
| `layer.rename` | `name` (`"Layer"`) | Rename the active layer |
| `layer.setOpacity` | `opacity` (`0.0..1.0` or `0..100`, default `1.0`) | Set active layer opacity |
| `layer.setBlendMode` | `mode` (default `"normal"`) | Set active layer blend mode (any of the 34 canonical keys) |
| `layer.setVisible` | `visible` (boolean; omits to toggle) | Show or hide the active layer |
| `layer.move` | `from` (active layer), `to` (0) | Reorder a layer in the stack |
| `layer.newFillLayer.solid` | `name` (`"Color Fill"`), `color` (fg color) | Add a non-destructive Solid Color fill layer |
| `layer.newFillLayer.gradient` | `name` (`"Gradient Fill"`), `from` (fg), `to` (bg), `angle` (`90.0`) | Add a non-destructive Linear Gradient fill layer |
| `layer.newShapeLayer.rect` | `name` (`"Rectangle"`), `x` (20), `y` (20), `w` (120), `h` (80), `radius` (0), `fill` (fg), `stroke` (`"#ffffff"`), `stroke_width` (0) | Add a vector Rectangle or Rounded Rectangle shape layer |
| `layer.newShapeLayer.ellipse` | `name` (`"Ellipse"`), `cx` (center), `cy` (center), `rx` (60), `ry` (60), `fill` (fg), `stroke` (`"#ffffff"`), `stroke_width` (0) | Add a vector Ellipse shape layer |
| `layer.newTextLayer` | `text` (`"BLOOD PHOTO"`), `x` (24), `y` (24), `size` (28), `color` (`"#ffffff"`), `bold` (`true`) | Add an editable Type layer |
| `layer.setText` | `text`, `size`, `color` | Update text content, font size, or color of the active Type layer |

## Layer Transform, Composition & Mask Commands (`layer.*`)

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `layer.translate` | `dx` (0), `dy` (0) | Move the active movable layer by pixel delta |
| `layer.transform` | `scale_x` (100), `scale_y` (100), `angle` (0) | Scale (percentage) and rotate (degrees) the active layer around its opaque center |
| `layer.flip` | `axis` (`"horizontal"` \| `"vertical"`, default `"horizontal"`) | Flip the active layer horizontally or vertically |
| `layer.mergeDown` | `{}` | Merge the active layer into the layer directly below it |
| `layer.stampVisible` | `{}` | Composite all visible layers into a new pixel layer at the top of the stack |
| `layer.rasterize` | `{}` | Convert a fill, shape, or type layer into pixels |
| `layer.viaCopy` | `{}` | Copy selected pixels (or the full active layer) into a new layer directly above |
| `layer.clippingMask` | `{}` | Toggle clipping mask binding the active layer to the layer below |
| `layer.addMask` | `{}` | Add a layer mask from the active selection (or fully revealed when no selection exists) |
| `layer.invertMask` | `{}` | Invert the active layer's mask |
| `layer.deleteMask` | `{}` | Remove the active layer's mask without modifying pixels |
| `layer.applyMask` | `{}` | Bake the active layer's mask into its alpha channel and remove the mask |

## Layer Style Commands (`layer.setStyle.*`)

Layer styles are stored non-destructively in `photo_doc.LayerStyles` and re-evaluate automatically whenever the layer's pixels, shape, or text change.

| Command ID | Parameters (JSON) | Description |
|---|---|---|
| `layer.setStyle.dropShadow` | `distance` (8.0), `blur` (8.0), `opacity` (0.65), `angle` (120.0) | Enable Drop Shadow on the active layer |
| `layer.setStyle.outerGlow` | `color` (`"#ffdc82"`), `blur` (10.0), `opacity` (0.75) | Enable Outer Glow on the active layer |
| `layer.setStyle.stroke` | `color` (`"#ffffff"`), `size` (2.0), `opacity` (1.0) | Enable Stroke outline style on the active layer |

### Layer, Mask & Style Example

```bash
hphoto run banner.bphoto \
  --cmd layer.newShapeLayer.rect --params '{"name":"Card","x":40,"y":40,"w":420,"h":120,"radius":16,"fill":"#1b2432"}' \
  --cmd layer.setStyle.dropShadow --params '{"distance":10,"blur":14,"opacity":0.55,"angle":120}' \
  --cmd layer.newTextLayer --params '{"text":"BLOOD PHOTO","x":72,"y":84,"size":36,"color":"#ffffff","bold":true}' \
  --cmd layer.setStyle.outerGlow --params '{"color":"#60a5fa","blur":8,"opacity":0.45}' \
  --out banner_titled.png
```
