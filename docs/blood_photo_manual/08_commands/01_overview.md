# Command Engine & CLI Overview

Every editing operation in Blood Photo—whether triggered from a desktop menu, a canvas gesture, the Command Palette, the headless CLI, or a remote AI agent—routes through a single JSON-parameterized command engine: `photo_engine.execute(mut session, command_id, params_json)`. All 103 registered commands share identical pixel output, selection-mask blending, and undo history across every interface.

## Unified Execution Model

| Surface | Entry Point | Use Case |
|---|---|---|
| Desktop Studio (`hphoto_ui`) | Menus, tools, dialogs, and **Command Palette (`⌘K`)** | Interactive editing with live GPU preview and history panel |
| Headless CLI (`hphoto`) | `hphoto run`, `hphoto batch`, `hphoto commands` | Shell pipelines, CI image generation, and directory batch processing |
| OSchema Binary RPC (`hphoto --server`) | `edit.command_exec`, `edit.command_batch`, `edit.command_list` | Remote automation, `hero_reflex` flows, and MCP-connected AI agents |

### Command Palette (`⌘K`)

In `hphoto_ui`, press **`⌘K`** to open the searchable Command Palette. Type any command ID or keyword (for example `curves`, `gaussian`, or `crop`) and press `Enter` to execute the command on the active document with default parameters. Every command executed through the palette commits a labeled step to the **History** panel.

### Pixel Targeting and Selection Blending

- **Automatic pixel targeting**: When running a `filter.*` or `adjust.*` command while an adjustment layer or group is active, the engine automatically targets the nearest unlocked pixel layer below it so chained batches work seamlessly.
- **Auto-rasterization**: Pixel filters and adjustments automatically rasterize fill, shape, or type layers if targeted directly; locked layers, adjustment layers without a pixel layer below, and groups return an explanatory error.
- **Selection-aware edits**: When an active selection mask exists, pixel-mutating commands blend the modified result inside the selection mask and preserve untouched pixels outside it.

## Single Command RPC (`edit.command_exec`)

AI agents and remote services invoke any of the 103 engine commands over the `edit` domain using `edit.command_exec`:

```json
{
  "document_id": "doc_01",
  "command": "filter.blur.gaussian",
  "params_json": "{\"radius\": 3.5}"
}
```

The server returns a structured `CommandExecResult`:

```json
{
  "command": "filter.blur.gaussian",
  "ok": true,
  "message": "Gaussian Blur",
  "data_json": "{}"
}
```

To discover the complete catalog programmatically at runtime, call `edit.command_list()` (or run `hphoto commands --json` from the shell).

## Atomic Batch RPC (`edit.command_batch`)

For multi-step agent workflows, `edit.command_batch` executes an ordered array of `CommandStep` entries in a single RPC round-trip via `photo_engine.run_actions`. Execution stops immediately on the first failing step and returns the per-step `CommandExecResult` list up to and including the failure:

```json
{
  "document_id": "doc_01",
  "steps": [
    {
      "command": "document.resize",
      "params_json": "{\"width\": 1280, \"height\": 720, \"resample\": \"bicubic\"}"
    },
    {
      "command": "layer.newAdjustmentLayer.vibrance",
      "params_json": "{\"vibrance\": 24, \"temperature\": 8}"
    },
    {
      "command": "filter.sharpen.unsharpMask",
      "params_json": "{\"amount\": 85, \"radius\": 1.4, \"threshold\": 2}"
    }
  ]
}
```

## Command Categories at a Glance

| Category | Count | Reference Page |
|---|---:|---|
| `document` | 10 | Document, Layer & Mask Commands |
| `layer` | 26 | Document, Layer & Mask Commands |
| `style` | 3 | Document, Layer & Mask Commands |
| `adjustment` | 20 | Adjustments & Filters Commands |
| `filter` | 20 | Adjustments & Filters Commands |
| `selection` | 12 | Selection, Edit, Painting & View Commands |
| `edit` | 6 | Selection, Edit, Painting & View Commands |
| `paint` | 3 | Selection, Edit, Painting & View Commands |
| `history` | 2 | Selection, Edit, Painting & View Commands |
| `analysis` | 1 | Selection, Edit, Painting & View Commands |
| **Total** | **103** | Full catalog via `hphoto commands` |
