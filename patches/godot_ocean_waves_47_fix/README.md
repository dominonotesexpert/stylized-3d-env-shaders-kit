# GodotOceanWaves — Godot 4.4–4.7 Push-Constant Compatibility Fix

## Why Upstream Fails on Godot 4.7

`2Retr0/GodotOceanWaves` targets **Godot 4.3** (`config/features=PackedStringArray("4.3", "Forward Plus")`).

In `assets/render_context.gd`, `RenderingContext.create_push_constant()` rounds every push-constant byte array up to a multiple of 16 bytes:

```gdscript
var padding := ceili(packed_size/16.0)*16 - packed_size
```

As a result:

| Compute Shader | Upstream GLSL `PushConstants` Size | `create_push_constant()` Supplied Size |
|---|---:|---:|
| `assets/shaders/compute/spectrum_compute.glsl` | 52 bytes (13 × 4) | 64 bytes |
| `assets/shaders/compute/spectrum_modulate.glsl` | 20 bytes (5 × 4) | 32 bytes |
| `assets/shaders/compute/fft_compute.glsl` | 4 bytes (1 × 4) | 16 bytes |
| `assets/shaders/compute/transpose.glsl` | 4 bytes (1 × 4) | 16 bytes |
| `assets/shaders/compute/fft_unpack.glsl` | 16 bytes (4 × 4) | 16 bytes (already aligned) |

Godot 4.3 accepted buffers larger than the reflected GLSL struct size as long as they were 16-byte aligned. Newer Godot 4.x builds (verified on **Godot 4.7.2** on NVIDIA L4) strictly check `pipeline->push_constant_size == p_size_bytes` and abort with:

```text
This compute pipeline requires (52) bytes of push constant data, supplied: (64)
```

## Recommended Options

1. **Guaranteed Baseline (Verified on NVIDIA L4)**: Open `demos/05_godot_ocean_waves` with **Godot 4.3** (`Forward+`, discrete GPU).
2. **Godot 4.4–4.7 Alignment Patch (Reversible)**: Run from the kit root:

```bash
python3 patches/apply_patches.py --apply --only ocean47
```

This appends `uint _pad0; uint _pad1; uint _pad2;` to the 4 unaligned GLSL `PushConstants` structs so the SPIR-V reflected sizes (`64`, `32`, `16`, `16`) match `assets/render_context.gd` while keeping 16-byte alignment intact, and clears `.godot/imported/*.glsl*` so Godot recompiles the shaders on next launch.

To restore clean upstream files at any time:

```bash
python3 patches/apply_patches.py --revert --only ocean47
```
