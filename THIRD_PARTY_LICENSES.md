# Third-Party Licenses & Upstream Attribution

This kit repository **does not vendor or re-license** any upstream source code or art assets. All 11 projects are referenced strictly as Git submodules pointing to their official upstream GitHub repositories at verified commits (audited on `2026-12-06`).

Please star and support the original authors directly!

## 1. Submodule Projects (11 Verified Upstream Repositories)

| Submodule Path | Upstream Repository | Pinned Commit | License (Verified from `LICENSE`) | Commercial Use & Attribution Notes |
|---|---|---|---|---|
| `demos/01a_sunshine_clouds2` | [Bonkahe/SunshineClouds2](https://github.com/Bonkahe/SunshineClouds2) | `a73a80b` | **MIT** (`Copyright (c) 2025 David House`) | Commercial use allowed; keep MIT copyright notice. |
| `demos/01b_clayjohn_volumetric_clouds` | [clayjohn/godot-volumetric-cloud-demo](https://github.com/clayjohn/godot-volumetric-cloud-demo) | `6f5ecab` | **MIT** (`Godot Engine contributors`) | Commercial use allowed; keep MIT copyright notice. |
| `demos/02_sky3d` | [TokisanGames/Sky3D](https://github.com/TokisanGames/Sky3D) | `b6c3928` | **MIT** (`LICENSE.txt`, `Cory Petkovsek and Contributors`) | Commercial use allowed; keep MIT copyright notice. |
| `demos/03_godot_grass` | [2Retr0/GodotGrass](https://github.com/2Retr0/GodotGrass) | `3785bec` | **MIT** (`Copyright (c) 2024 Ethan Truong`) | Commercial use allowed; keep MIT copyright notice. |
| `demos/04_ez_tree` | [dgreenheck/ez-tree](https://github.com/dgreenheck/ez-tree) | `dcf309b` | **MIT** (`Copyright (c) 2024 Daniel Greenheck`) | Commercial use allowed; keep MIT copyright notice. PBR textures stored in Git LFS. |
| `demos/05_godot_ocean_waves` | [2Retr0/GodotOceanWaves](https://github.com/2Retr0/GodotOceanWaves) | `a171446` | **MIT** (`Copyright (c) 2024 Ethan Truong`) | Commercial use allowed; keep MIT copyright notice. |
| `demos/06a_tidewater_webgpu` | [dgreenheck/tidewater](https://github.com/dgreenheck/tidewater) | `4811ba4` | **MIT** (`Copyright (c) 2026 DRG Software Solutions LLC`) | Commercial use allowed; keep MIT copyright notice. Also check upstream `CREDITS.md` for any third-party media credits. |
| `demos/06b_gdquest_godot_shaders` | [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | `158a490` | **Dual License**: Source code (scripts, scenes, shaders) = **MIT**; Art assets (textures & 3D models) = **CC-BY-NC-SA 4.0** | **IMPORTANT**: Shaders & GDScript are MIT-commercial-safe, **but demo 3D models & image textures are Non-Commercial (`CC-BY-NC-SA 4.0`)**. Replace all demo art assets with your own before commercial shipping! |
| `demos/06c_three_good_godrays` | [Ameobea/three-good-godrays](https://github.com/Ameobea/three-good-godrays) | `2d15ba9` | **zlib License** (`Copyright © 2022 Casey Primozic`, adapted from `N8python/goodGodRays`) | Commercial use allowed; do not misrepresent origin, mark altered versions clearly, and preserve the zlib notice in source distributions. |
| `demos/07a_summer_cycle_ghibli` | [StarKnightt/summer-cycle](https://github.com/StarKnightt/summer-cycle) | `6ce2568` | **MIT** (`Copyright (c) 2026 Prasenjit`) | Commercial use allowed; ships zero external image/model/audio files. Keep MIT copyright notice. |
| `demos/07b_threejs_paint_shader` | [SeloSlav/threejs-stylized-paint-shader](https://github.com/SeloSlav/threejs-stylized-paint-shader) | `8b7b006` | **MIT** (`Copyright (c) 2026 Martin Erlic`) | Commercial use allowed; procedural scenes only. Keep MIT copyright notice. |

## 2. Optional Companion References (Not Submodules)

| Repository | Stars (2026-12-06) | License | Role |
|---|---:|---|---|
| [IcterusGames/SimpleGrassTextured](https://github.com/IcterusGames/SimpleGrassTextured) | 589 | **MIT** | Godot 4 interactive player-bending grass & editor brush painting companion to Layer 3. |
| [Chrisknyfe/boujie_water_shader](https://github.com/Chrisknyfe/boujie_water_shader) | 191 | **MIT** | Lightweight stylized infinite water / caustics alternative to Layer 5 without heavy FFT compute shaders. |
