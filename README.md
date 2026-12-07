# Stylized 3D Environment Shaders — 7-Layer Open-Source Debug Kit

<p align="center">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.ko.md">한국어</a>
</p>

> A lightweight, Git-submodule-based debug & showcase workbench curating **11 live-tested open-source stylized 3D environment shader repositories** (`13,983★` total, all MIT / zlib code) across **7 architectural layers** (Godot 4 + Three.js + WebGPU).
>
> Companion video series & engineering notes by [@BeyondTheBoxCN](https://x.com/BeyondTheBoxCN) · 中文完整说明与避坑指南请直接阅读 [**README.zh-CN.md**](README.zh-CN.md).

![7-Layer Stylized 3D Environment Shaders Preview](docs/cover_preview.jpg)

---

## Why This Kit?

Open-source stylized 3D environment shaders (volumetric clouds, day/night skies, wind grass, procedural trees, FFT ocean waves, volumetric godrays, and painterly brushwork) are scattered across separate repositories. Cloning them manually often hits recurring setup friction: missing Git LFS textures, Godot 4.7 push-constant mismatches, integrated GPU MoltenVK failures, or debug cubes left in demo scenes.

This repository packages all **7 layers (11 upstream repositories)** into a single lightweight workbench (`< 1 MB`) without re-hosting or re-licensing any third-party source code:

- **Selective shallow cloning (`--depth 1`)**: All 11 upstream repositories are pinned to verified commits via `.gitmodules`. Pull all 11 at once, or pull only the single layer you want.
- **Automatic `ez-tree` Git LFS texture recovery**: Detects unresolved 130-byte LFS pointers in `04_ez_tree` and fetches all 40 real 1K PBR bark/leaf textures via `git lfs pull` or direct HTTPS fallback — works even without `git-lfs` installed.
- **Reversible compatibility patches & debug scenes**: Includes an idempotent 16-byte push-constant alignment patch (`patches/apply_patches.py --apply --only ocean47`) for running `GodotOceanWaves` on Godot 4.4–4.7, plus strictly-typed non-destructive showcase scripts for `Sky3D` (24h timelapse), `SunshineClouds2` (hides debug white cube + scenic cloud-canyon flight), and `clayjohn/godot-volumetric-cloud-demo` (dynamic weather cycle).
- **Cross-platform 1-click launcher**: Interactive menu (`1–11`) for macOS / Linux (`bash`) and Windows (`PowerShell`), with `--editor` / `-Editor` support for opening Godot projects directly in the editor.

---

## 7-Layer Architecture & Demo Index

| ID | Layer | Upstream Repository (Star the Original Authors!) | Stars (2026-12-06) | Verified License | Engine & GPU Notes | Video / Live Demo |
|---:|---|---|---:|---|---|---|
| **1** | 01 Clouds | [Bonkahe/SunshineClouds2](https://github.com/Bonkahe/SunshineClouds2) | 646 | MIT | Godot 4.4+ Forward+ (discrete GPU) | Main 0:03 · Reply 1/7 |
| **2** | 01 Clouds | [clayjohn/godot-volumetric-cloud-demo](https://github.com/clayjohn/godot-volumetric-cloud-demo) | 366 | MIT | Godot 4 Forward+ (dGPU recommended) | Reply 1/7 |
| **3** | 02 Day/Night Sky | [TokisanGames/Sky3D](https://github.com/TokisanGames/Sky3D) | 976 | MIT | Godot 4.3+ (Forward+ / Mobile / Compat) | Main 0:07 · Reply 2/7 |
| **4** | 03 Wind Grass | [2Retr0/GodotGrass](https://github.com/2Retr0/GodotGrass) | 712 | MIT | Godot 4 Forward+ (GPU MultiMesh) | Main 0:10 · Reply 3/7 |
| **5** | 04 Procedural Trees | [dgreenheck/ez-tree](https://github.com/dgreenheck/ez-tree) | 1,813 | MIT | Three.js WebGL (runs on iGPU) | Main 0:14 · Reply 4/7 |
| **6** | 05 FFT Ocean | [2Retr0/GodotOceanWaves](https://github.com/2Retr0/GodotOceanWaves) | 3,372 | MIT | **Godot 4.3** Forward+ (dGPU; see 4.7 patch) | Main 0:17 · Reply 5/7 |
| **7** | 06 WebGPU Ocean | [dgreenheck/tidewater](https://github.com/dgreenheck/tidewater) | 1,526 | MIT | Pure WebGPU + WGSL (no framework) | Main 0:21 · Reply 6/7 · [Live](https://dgreenheck.github.io/tidewater/) |
| **8** | 06 Stylized Shaders | [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | 4,259 | **Code: MIT** / Art: CC-BY-NC-SA 4.0 | Godot 4 (runs on iGPU) | Main 0:21 · Reply 6/7 |
| **9** | 06 Godrays | [Ameobea/three-good-godrays](https://github.com/Ameobea/three-good-godrays) | 239 | zlib | Three.js WebGL (runs on iGPU) | Reply 6/7 · [Live](https://three-good-godrays.ameo.design) |
| **10** | 07 Ghibli World | [StarKnightt/summer-cycle](https://github.com/StarKnightt/summer-cycle) | 73 | MIT | Three.js (zero external assets; dGPU + Chromium) | Main 0:24 · Reply 7/7 · [Live](https://starknightt.github.io/summer-cycle/) |
| **11** | 07 Painterly Shader | [SeloSlav/threejs-stylized-paint-shader](https://github.com/SeloSlav/threejs-stylized-paint-shader) | 1 | MIT | Three.js 0.185 (zero external assets; runs on iGPU) | Main 0:24 · Reply 7/7 · [Live](https://seloslav.github.io/threejs-stylized-paint-shader/) |

> **Optional Companion References (not submodules)**:
> - Interactive player-bending grass & editor brush plugin: [IcterusGames/SimpleGrassTextured](https://github.com/IcterusGames/SimpleGrassTextured) (`589★` · MIT)
> - Lightweight stylized infinite water / caustics (no compute shaders): [Chrisknyfe/boujie_water_shader](https://github.com/Chrisknyfe/boujie_water_shader) (`191★` · MIT)

---

## Quickstart

### Prerequisites
- **Git** (required) and **Python 3.9+** (for patch scripts & serving `three-good-godrays`)
- **Godot 4.3+** for Godot demos (`GodotOceanWaves` is verified on **Godot 4.3**; for Godot 4.4–4.7 apply the optional patch below)
- **Node.js 18+** for Web demos (`pnpm` / `corepack` recommended for demos `#10` and `#11`)

### macOS / Linux

```bash
# 1. Clone the lightweight workbench (< 1 MB)
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 2. Initialize only what you need (shallow clone)
./scripts/setup.sh 3 5 11      # Lightweight starter set (works on integrated GPUs)
./scripts/setup.sh web         # Pull all 5 Three.js / WebGPU demos + install deps
./scripts/setup.sh godot       # Pull all 6 Godot 4 demos + install debug helpers
./scripts/setup.sh all         # Pull all 11 demos + auto-resolve ez-tree LFS textures

# 3. Launch interactively or by demo ID
./scripts/launch.sh
./scripts/launch.sh 5          # Start ez-tree dev server
./scripts/launch.sh 3 --editor # Open Sky3D in the Godot Editor
```

### Windows (PowerShell)

```powershell
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# Initialize selected demos (all | godot | web | 1..11)
.\scripts\setup.ps1 3 5 11

# Launch interactively or directly
.\scripts\launch.ps1
.\scripts\launch.ps1 5
.\scripts\launch.ps1 3 -Editor
```

> If `godot` is not on your `PATH`, pass `GODOT_BIN` explicitly:
> - macOS / Linux: `GODOT_BIN=/path/to/godot ./scripts/launch.sh 3`
> - Windows: `$env:GODOT_BIN = "C:\Tools\Godot_v4.3.exe"; .\scripts\launch.ps1 6`

---

## Patches & Showcase Helpers

```bash
# Inspect patch and debug scene status
python3 patches/apply_patches.py --status

# Install non-destructive showcase wrappers (Sky3D 24h timelapse / SunshineClouds2 clean cam / clayjohn weather)
python3 patches/apply_patches.py --apply --only debug

# Resolve ez-tree's 40 Git LFS 1K PBR textures (works without git-lfs installed)
python3 patches/apply_patches.py --apply --only eztree_lfs

# Apply reversible 16-byte GLSL push-constant patch for GodotOceanWaves on Godot 4.4–4.7
python3 patches/apply_patches.py --apply --only ocean47

# Revert all patches and showcase wrappers back to clean upstream state
python3 patches/apply_patches.py --revert
```

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for real-world hardware & driver notes (Intel MoltenVK, Godot 4.7 push constants, Git LFS, Sky3D strict typing, WebGPU, and discrete GPU requirements).

---

## Recommended Stacks

- **Godot 4 Stylized Open World**: Combine Layers `01 (SunshineClouds2 / clayjohn)` + `02 (Sky3D)` + `03 (GodotGrass)` + `05 (GodotOceanWaves or boujie_water_shader)` + `06 (gdquest/godot-shaders)`
- **Browser 3D / Three.js / WebGPU Experiences**: Combine Layers `04 (ez-tree GLB export)` + `06 (tidewater / three-good-godrays)` + `07 (summer-cycle / threejs-stylized-paint-shader)`

---

## Licensing & Attribution

- All launcher scripts, compatibility patches, showcase GDScripts, and documentation authored in this kit are licensed under the **MIT License** (see [LICENSE](LICENSE)).
- Every upstream repository under `demos/` is linked via Git submodule to its official repository and remains governed by its own license and copyright.
- **Important commercial note**: In `gdquest-demos/godot-shaders`, source code and shaders are **MIT**, while bundled 3D models and image textures are **CC-BY-NC-SA 4.0 (Non-Commercial)** — replace demo art assets with your own before commercial shipping. See [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) for the complete table.
