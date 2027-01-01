# Retouch & Composite Your First Photo in 5 Minutes

This hands-on walkthrough takes you from launching `hphoto_ui` to exporting a finished, non-destructively graded composite in under five minutes. Every edit uses live layers and history states, so you can undo or readjust any step at any time.

## Step 1 — Launch and Open a Photo or PSD

Start the desktop studio from your terminal (or open a file directly):

```bash
hphoto_ui
# or open an existing photo, WebP, ORA, or multi-layer PSD directly:
hphoto_ui ~/Pictures/portrait.jpg
```

When launched without arguments, Blood Photo opens the 7-layer **Sunset Coast** sample project so you can explore right away. To load your own file from inside the app:

1. Press **`⌘O`** (or choose **File > Open…**).
2. Use the left **Places** sidebar (`Home`, `Desktop`, `Documents`, `Downloads`, `Pictures`) or **Recent** list, or filter the current folder with the **Search** box.
3. Select any supported image or layered document (`.png`, `.jpg`, `.jpeg`, `.webp`, `.psd`, `.ora`, `.bphoto`, `.svg`, `.qoi`, `.tga`, `.ppm`, `.bmp`, `.gif`) and click **Open**.
4. Press **`⌘0`** to fit the canvas to your window or **`⌘1`** to inspect pixels at 100%.

> **Tip:** Prefer dark mode while grading photos? Click the **Sun / Moon** toggle in the top-right header (or choose **View > Dark Appearance**). It is one setting for all Blood windows, kept in `~/.config/hero-blood/theme.env` (`THEME_DARK=true` or `false`).

## Step 2 — Grade Tone and Color Non-Destructively

Adjustment layers sit above your image and compute live on every frame without modifying the underlying pixels.

1. Click the **Adjust** tab in the right studio inspector.
2. Click **Curves** (or choose **Image > Levels…**) to add a Curves adjustment layer. In the **Props** tab, raise **Highlights** slightly (`96`), nudge **Midtones** (`54`), and lift **Shadows** (`4`) for a smooth filmic S-curve.
3. Return to the **Adjust** tab and click **Vibrance**. In the live parameter dialog, drag **Vibrance** to `+25` and **Temperature** to `+10`, watching the canvas update in real time before clicking **OK**.
4. Click the **Hist** tab to verify there is no unintended highlight or shadow clipping on the live RGB + Luminance histogram.

To compare your grade against the original photo, click the **eye icon** beside `Curves 1` or `Vibrance 1` in the **Layers** panel to toggle each adjustment layer on and off.

## Step 3 — Select, Mask, and Paint with the Brush Tool

Use selections and layer masks to localize retouching or paint new highlights without erasing original pixels.

1. Press **`⇧⌘N`** (or click **`+`** at the bottom of the **Layers** panel) to add a fresh transparent Pixel layer.
2. Press **`L`** to activate the **Polygonal Lasso** (or **`M`** for Rectangular Marquee / **`W`** for Magic Wand) and trace a region on the canvas. Marching ants mark the active selection; refine soft edges via **Select > Feather…** if needed.
3. Press **`B`** to switch to the **Brush** tool. Adjust **Size** (or tap **`[`** and **`]`**), **Hardness**, and **Opacity** in the top context bar.
4. Pick a foreground color in the **Color** tab (or press **`I`** for the Eyedropper to sample from the canvas), then paint smoothly across the canvas. The live stroke overlay and brush ring preview your path and commit cleanly as one undoable step on mouse release.
5. To hide part of any layer non-destructively instead of erasing it, click **Mask** in the **Layers** footer (or **Layer > Add Layer Mask**), then toggle **Layer > Invert Mask** or refine it at any time.
6. Press **`⌘D`** when finished to clear the selection.

<!-- mdbooklet:image width="100%" align="center" caption="Freehand Brush painting with live stroke preview, brush ring cursor, top context bar controls, and active Polygonal Lasso selection" -->
![Brush tool painting with active Lasso selection](img/stroke_light.png)

## Step 4 — Add Editable Typography and Live Layer Styles

Text and vector shapes stay crisp and editable until you flatten or export to a raster format.

1. Press **`T`** to select the **Type** tool and click where you want a headline on the canvas (or click an existing text layer in the **Layers** panel to edit it).
2. In the **Props** tab (**Character & Type Layer**), edit the text string, drag **Font Size (px)**, toggle **Bold**, click **Use FG Color**, and fine-tune **Position X / Y** (or press **`V`** for the Move tool and drag directly on canvas).
3. Click **`Styles...`** in the **Props** tab (or choose **Layer > Layer Style…**) to open the live Layer Style modal.
4. Enable **Drop Shadow** (for example Distance `6`, Blur `8`, Opacity `70%`), **Outer Glow**, or **Stroke Outline**, then click **Done**. To reuse the exact same look on another layer, click **Copy Style**, select the target layer, and click **Paste Style**.

<!-- mdbooklet:image width="100%" align="center" caption="Live Character & Type Layer inspector in the Props tab for editing headline text, size, weight, color, and position" -->
![Type Layer inspector in the Props tab](img/type_edit_light.png)

## Step 5 — Apply a Live-Preview Filter

Filters change the pixels of a layer (and automatically respect active feathered selections). You can undo a filter, but not turn it down later as you can with an adjustment layer.

1. Select your photo or background pixel layer in the **Layers** panel.
2. Open the **Filter** tab in the right inspector (or the **Filter** menu in the header) and click **Gaussian Blur**, **Unsharp Mask**, or **Vignette**.
3. Drag the sliders in the floating, non-dimmed dialog to inspect the exact live preview right on the canvas.
4. Click **OK** to commit the filter as one history state, or **Cancel** to revert instantly with zero history clutter.

## Step 6 — Save Your Project and Export for Delivery

Keep your editable layered master safe, then export flattened deliverables for web or print:

1. **Save the layered master (`⌘S`)**: Blood Photo saves layered projects as `.bphoto` by default. If your document originally came from a flat format (like `.jpg`, `.png`, or `.webp`) and you added layers, pressing **`⌘S`** automatically opens **Save As** defaulting to `.bphoto` so your layers are never silently flattened.
2. **Export for sharing (`⌥⇧⌘S` or the top-right Export button)**:
   - Choose **`PNG`** for lossless graphics with transparency, **`JPEG`** for compact photos (adjusting **Quality** `10–100`), **`PSD`** or **`ORA`** to give the layers to another app (text becomes a picture there, and adjustment layers do nothing any more: see [Formats](05_formats_and_cli.md)), or **`QOI` / `TGA` / `PPM` / `BMP`**. *(Note: WebP is supported for opening/importing; export to PNG or JPEG for universal web delivery.)*
   - Optionally adjust **Scale %** (`25%–200%`) and check the live output pixel dimensions and estimated file size before clicking **Export**.

## Essential Keyboard Shortcuts Cheat Sheet

| Workflow | Shortcuts |
|---|---|
| Open / Save / Save As / Export As | `⌘O` / `⌘S` / `⇧⌘S` / `⌥⇧⌘S` |
| Undo / Redo / Command Palette | `⌘Z` / `⇧⌘Z` / `⌘K` |
| Move / Crop / Hand / Zoom | `V` / `C` (`Enter` apply, `Esc` cancel) / `H` / `Z` |
| Fit Canvas / 100% / Zoom In / Out | `⌘0` / `⌘1` / `⌘+` / `⌘−` |
| Marquee / Lasso / Magic Wand / Deselect | `M` (`⇧M` ellipse) / `L` / `W` / `⌘D` |
| Brush / Eraser / Clone / Eyedropper | `B` / `E` / `S` / `I` |
| Brush Size Smaller / Larger / Swap FG & BG | `[` / `]` / `X` (`D` resets to default colors) |
| Type / Shape / New Layer / Merge Down | `T` / `U` (`⇧U` ellipse) / `⇧⌘N` / `⌘E` |

See [Desktop UI, Shortcuts, and Testing](06_development_and_testing.md) for the complete 40+ shortcut reference.

## Quick Troubleshooting

| Symptom | Likely Cause & Fix |
|---|---|
| Brush or filter appears to do nothing | Check the active layer in **Layers**: painting and pixel filters require a visible, unlocked `Pixel` layer (select `Background` or press `⇧⌘N` for a new pixel layer). Also press `⌘D` in case an off-screen selection is active. |
| Shortcut key did not switch tools | A text input field, modal dialog, menu, or the Command Palette (`⌘K`) currently has focus. Press `Esc` or click outside the field to return focus to the canvas. |
| `⌘S` opened Save As instead of overwriting | Save safety protects multi-layer documents from being silently flattened into `.png`/`.jpg`/`.webp`. Save once as `.bphoto`, which keeps everything, or use **Export As (`⌥⇧⌘S`)** for a flat copy. |
| Need to export to WebP | Blood Photo imports `.webp` natively, while export targets `.png`, `.jpg`, `.psd`, `.ora`, `.bphoto`, `.qoi`, `.tga`, `.ppm`, and `.bmp`. Export lossless `.png` or high-quality `.jpg` instead. |
| `hphoto` or `hphoto_ui` not found in shell | Ensure `~/hero/bin` is on your `PATH`, or reinstall from the repo with `make install`. |
| Want to automate this workflow headlessly | Run `hphoto commands` to see all 103 JSON commands and chain them with `hphoto run` or `hphoto batch` (see [File Browser, Formats, and CLI Reference](05_formats_and_cli.md)). |
