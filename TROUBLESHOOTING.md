# Troubleshooting & Real-World Hardware Notes

Every pitfall below was encountered directly during real compilation & rendering tests across **macOS (Intel UHD Graphics 630 + MoltenVK)** and **Linux (NVIDIA L4 24GB + Vulkan 1.4.312 + Chrome WebGPU)**.

---

## 1. Godot 4 Compute Shaders Fail on Old Intel Integrated GPUs / MoltenVK

**Affected demos**: `01a_sunshine_clouds2`, `05_godot_ocean_waves`

**Symptom**:
```text
[mvk-error] VK_ERROR_INITIALIZATION_FAILED: Compute pipeline compile failed (Error code 2):
AIR builtin function was called but no definition was found..
ERROR: Couldn't create Vulkan compute pipelines (VkResult error -3).
```

**Cause**: Older macOS Intel iGPUs running Vulkan via MoltenVK fail to compile certain Godot 4 Forward+ compute shaders.

**Workaround**:
- Run Compute Shader demos on a **discrete GPU** (Windows/Linux NVIDIA/AMD or Apple Silicon macOS with modern Godot builds), or spin up a short-lived cloud GPU VM.
- If you only have an Intel iGPU and want to debug right away, start with demos **`#3 (Sky3D)`**, **`#5 (ez-tree)`**, **`#8 (gdquest/godot-shaders)`**, **`#9 (three-good-godrays)`**, and **`#11 (threejs-stylized-paint-shader)`**.

---

## 2. `GodotOceanWaves` Fails on Godot 4.7 with Push-Constant Size Mismatch

**Affected demo**: `05_godot_ocean_waves`

**Symptom**:
```text
This compute pipeline requires (52) bytes of push constant data, supplied: (64)
```

**Cause**: `assets/render_context.gd` pads push-constant arrays to 16-byte multiples (`52 -> 64`, `20 -> 32`, `4 -> 16`) as required by Godot 4.3, whereas Godot 4.7 enforces exact match against the GLSL `PushConstants` struct size.

**Fix**:
- **Guaranteed baseline (verified on NVIDIA L4)**: Run `demos/05_godot_ocean_waves` with **Godot 4.3** (`Forward+`, discrete GPU).
- **Godot 4.4–4.7 patch**: Run `python3 patches/apply_patches.py --apply --only ocean47` to pad the 4 unaligned GLSL `PushConstants` structs (`spectrum_compute.glsl`, `spectrum_modulate.glsl`, `fft_compute.glsl`, `transpose.glsl`) to `64 / 32 / 16 / 16` bytes and clear cached `.godot/imported/*.glsl*` files. See [patches/godot_ocean_waves_47_fix/README.md](patches/godot_ocean_waves_47_fix/README.md).

---

## 3. `ez-tree` Renders Black / Missing Bark & Leaf Textures

**Affected demo**: `04_ez_tree`

**Cause**: All 40 1K PBR bark, leaf, and ground textures under `src/app/public/textures/` (and `src/lib/assets/`) are stored in **Git LFS**. Cloning without `git-lfs` leaves 130-byte text pointer files on disk.

**Fix**:
Run:
```bash
python3 patches/apply_patches.py --apply --only eztree_lfs
```
This runs `git lfs pull` if `git-lfs` is available, or automatically downloads the real texture binaries from `media.githubusercontent.com` at the exact pinned commit if `git-lfs` is not installed.

---

## 4. `Sky3D` Rejects Custom GDScripts with Parse Errors

**Affected demo**: `02_sky3d`

**Cause**: `demos/02_sky3d/project.godot` treats untyped GDScript variable warnings as hard errors.

**Fix**: Always annotate types explicitly when adding scripts inside `02_sky3d`, e.g. `var t: float = 0.0` instead of `var t = 0.0`. See [patches/debug_scenes/sky3d_24h_timelapse.gd](patches/debug_scenes/sky3d_24h_timelapse.gd) for a clean strictly-typed example.

---

## 5. `SunshineClouds2` Default View Shows High Altitude + White Debug Cube

**Affected demo**: `01a_sunshine_clouds2`

**Fix**: Run `python3 patches/apply_patches.py --apply --only debug` and launch demo `#1` via `./scripts/launch.sh 1` (which opens `ExampleSceneKit.tscn`, automatically hiding the debug `MeshInstance3D` cube and positioning the camera inside the volumetric cloud layer).

---

## 6. `tidewater` WebGPU & Tutorial Popup / Free-Fly Camera

**Affected demo**: `06a_tidewater_webgpu`

- Requires a browser and GPU driver with **WebGPU enabled** (Chrome / Edge 113+ on desktop GPU).
- Append `?fly` to the URL (`http://127.0.0.1:5189/?fly`) to start in free-fly camera mode (`WASD` + `Space`/`E` up + `Q`/`C` down, drag mouse to look; press `F` to toggle between walking and free-cam).

---

## 7. `summer-cycle` Low FPS on Integrated GPUs

**Affected demo**: `07a_summer_cycle_ghibli`

- Upstream README explicitly notes it targets a **desktop discrete GPU** and a **Chromium-based browser** (developed and benchmarked on an RTX 4060).
- Useful URL flags:
  - `?autoplay=1` — hands-off autonomous cycling ride with minimal UI
  - `?autoplay=1&timelapse=1` — 40-second afternoon-to-dusk timelapse

---

## 8. `three-good-godrays` Demo Scenes (`#dirlight`, `#pointlight`, `#sponza`)

**Affected demo**: `06c_three_good_godrays`

- Upstream tracks `demo/src/` and `demo/static/`, not the compiled `public/demo/` bundle. `./scripts/setup.sh 9` (and `./scripts/launch.sh 9`) automatically runs `npm run copy-files && npm run build:js` before serving.
- Switch scenes via URL hash: `#dirlight`, `#pointlight`, or `#sponza` (note: `#sponza` fetches `sponza.glb` over the internet on load).
