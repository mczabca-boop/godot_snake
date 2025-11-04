# Godot Snake Game (Web Version)

A simple Snake game built with **Godot 4.5.1** and exported to run directly in a **web browser** via **WebAssembly (WASM)**.

---

## Overview

This project demonstrates how to:
- Build a complete 2D Snake game in Godot using **GDScript**
- Export it to a **WebGL / HTML5 playable version**
- Run and test it locally using **Node.js static server (`serve`)**

---

## Project Structure

godot_snake/
├── Snake.html # Game entry point (web page)
├── Snake.js # JavaScript loader
├── Snake.wasm # Compiled Godot engine (WebAssembly)
├── Snake.pck # Packed game resources
├── game.tscn # Godot scene file
├── game.gd # Main game script
├── export_presets.cfg # Export configuration
└── project.godot # Godot project config

yaml
 

---

## Requirements

| Tool | Version | Purpose |
|------|----------|----------|
| Godot Engine | 4.5.1 (stable) | Game creation and export |
| Node.js | ≥ 18.0 | Local web server via `npx serve` |
| Web browser | Latest Chrome / Edge / Firefox | Run and test the game |

---

## Running Locally

### 1. Export the Web Version (from Godot)
1. Open Godot → `Project → Export…`
2. Click `Add… → Web`
3. Keep default settings and click `Export Project`
4. Export to a folder (e.g. `build/web/`)
5. The following files will be generated:
Snake.html, Snake.js, Snake.wasm, Snake.pck, ...

yaml
 

---

### 2. Run a Local Web Server

Open a terminal in the exported folder and run:

```bash
npx serve .
When prompted to install, press y.

Expected output:

cpp
 
Serving!
- Local:    http://localhost:3000
- Network:  http://10.0.0.xx:3000
3. Open the Game in Browser
Open your browser and go to:

http://localhost:3000/Snake.html

Wait for the loading screen — the game will start automatically.

How It Works
Snake.wasm: Compiled Godot engine in WebAssembly form

Snake.pck: Packed resources (scripts, scenes, textures)

Snake.js: Loader script that initializes the engine and loads assets

Snake.html: The webpage that hosts the <canvas> for rendering

When the page loads:

Snake.js starts the Godot WebAssembly runtime.

The .wasm file runs inside the browser’s sandbox.

Game data is loaded from .pck.

Rendering and logic happen inside the <canvas> via WebGL.

Notes
If you see a directory listing (instead of the game), make sure you’re visiting:

arduino
 
http://localhost:3000/Snake.html
A missing favicon (404) is normal — it doesn’t affect the game.

To share online, upload all files to any static hosting (e.g. GitHub Pages, Netlify, Vercel, itch.io).

Optimization
Enable Gzip / Brotli compression in export settings for faster load.

Use npx live-server for auto-reload while editing.

For mobile browsers, consider touch input mapping.