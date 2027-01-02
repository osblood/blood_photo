# Introduction

**Blood Photo is a photo editor in which changes of light and colour lie on top of the photo, so you can change or remove them later.** It works in a window, and also without one, for a script or an agent. It runs on your own machine.

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hphoto` is one of them.

## Why we made it

You make the sky of a photo warmer, and you save it. A week later it is too much. If the colour went into the photo itself, you have to begin again from the original. In Blood Photo the warmth is a layer of its own. You turn it down or throw it away, and the photo below it was never touched.

The second problem is a pile of photos. Nobody wants to do the same four steps by hand for two hundred pictures. A script or an agent must be able to do what you do with the mouse, and get the same result.

Blood Photo is a port of [PhotoCraft](https://github.com/storytold/photocraft), which is open source. We thank its makers. Ours is written in Blood, the language of our apps.

## What it does

| You can | With |
|---|---|
| make a photo lighter, warmer or black and white, and change your mind later | 17 kinds of [adjustments](04_adjustments_and_filters.md), each a layer of its own |
| blur, sharpen, add grain or darken the edges | 20 [filters](04_adjustments_and_filters.md), which you see before you press **OK** |
| put photos, text and shapes over each other | [layers](03_layers_and_compositing.md), with 34 ways to mix them, and with masks |
| add a shadow, a glow or an edge | 7 [layer styles](03_layers_and_compositing.md), which follow the layer |
| select, paint, copy a spot and crop | 23 [tools](03_layers_and_compositing.md) |
| do the same to a whole folder | the command [`hphoto batch`](05_formats_and_cli.md) |

<!-- mdbooklet:image width="100%" align="center" caption="Blood Photo desktop studio in Light mode showing the 7-layer Sunset Coast composition and live Curves inspector" -->
![Blood Photo desktop studio in Light mode](img/editor_light.png)

The tools are at the left. At the right are the settings of the chosen layer, and below them all layers. The button with the moon makes the window dark.

<!-- mdbooklet:image width="100%" align="center" caption="Blood Photo desktop studio in Dark mode with persistent appearance preference" -->
![Blood Photo desktop studio in Dark mode](img/editor_dark.png)

## How it fits together

<!-- mdbooklet:image width="100%" align="center" caption="The window and the program without a window have the same code, and work on the same files" -->
![Who uses it, the two programs, the code that they share, and your files](svg/parts.svg)

1. There are two programs. `hphoto_ui` is the window. `hphoto` has no window: you give it commands, or it runs as a service for other apps.
2. Both contain the same code. The window does not need the service to run.
3. Each edit is one of 103 commands. So a click, a line in a script and a call from an agent make the same change, and each can be undone.
4. To show the picture, the app adds up the layers from the lowest to the top.
5. Your work is a `.bphoto` file, with all layers in it. For others you export a PNG, a JPEG or another kind.

More in [Architecture](02_architecture.md).

## What makes it different

- **It also works without a window.** `hphoto` needs no screen and no graphics card, so it runs on a server.
- **An agent uses the same commands as you.** It does not have to click in a window. `hphoto commands` lists all of them.
- **Nothing is uploaded.** The app works with files on your own disk.
- **It does not lose your layers by accident.** When you save a photo with layers as a `.jpg` or a `.png`, it offers `.bphoto` in its place.

Older editors do other things better: real fonts, and Photoshop files with everything in them. See below.

## How far it is

- **It works:** layers, masks, adjustments, filters, painting, undo up to 50 steps, and the files in [Formats](05_formats_and_cli.md). Automatic tests cover the library, the service and the window: see [Testing](06_development_and_testing.md).
- **Open work of the service stays open over a stop:** it is written some seconds after each change. Only what you could undo is gone then.
- **A filter changes the layer itself.** It is not a layer on top, as an adjustment is. You can undo it, but not turn it down next week. Use a copy of the layer.
- **No fonts.** Letters have one simple shape, made of small blocks.
- **A Photoshop file does not keep everything.** All layers are in it, but text and shapes become ordinary pictures, and the layers of the adjustments do nothing any more. When we opened our example again from such a file, its colours were a little different. Keep your work as `.bphoto`.
- **WebP and SVG** can be opened, and not written.
- **Not measured:** how fast it is with very large photos.
- It is new. Keep a copy of a photo that you love.

## Where to go

| You want to | Read |
|---|---|
| edit your first photo | [Your first photo in 5 minutes](01_user_guide.md) |
| know all about layers and tools | [Layers, tools and compositing](03_layers_and_compositing.md) |
| change light and colour | [Adjustments and filters](04_adjustments_and_filters.md) |
| know which files it reads, or write a script | [Formats and commands](05_formats_and_cli.md), [All commands](08_commands/01_overview.md) |
| use it from another app | [The service](07_rpc_service.md) |
| build it, or find a key | [Keys, building and testing](06_development_and_testing.md) |
| know how it is built | [Architecture](02_architecture.md) |
