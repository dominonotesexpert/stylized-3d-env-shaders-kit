#!/usr/bin/env python3
"""
Idempotent, reversible compatibility patcher & showcase helper installer for
stylized-3d-env-shaders-kit.

Usage:
  python3 patches/apply_patches.py --status
  python3 patches/apply_patches.py --apply [--only ocean47|debug|eztree_lfs]
  python3 patches/apply_patches.py --revert
"""
import argparse
import shutil
import subprocess
import sys
import urllib.request
from pathlib import Path

KIT_ROOT = Path(__file__).resolve().parent.parent
DEMOS = KIT_ROOT / "demos"
DEBUG_SRC = KIT_ROOT / "patches" / "debug_scenes"

OCEAN_GLSL_FILES = [
    "assets/shaders/compute/spectrum_compute.glsl",
    "assets/shaders/compute/spectrum_modulate.glsl",
    "assets/shaders/compute/fft_compute.glsl",
    "assets/shaders/compute/transpose.glsl",
]
OCEAN_OLD = "\tuint cascade_index;\n};"
OCEAN_NEW = (
    "\tuint cascade_index;\n"
    "\tuint _pad0; // kit-godot47-fix: 16-byte push_constant alignment\n"
    "\tuint _pad1; // kit-godot47-fix\n"
    "\tuint _pad2; // kit-godot47-fix\n"
    "};"
)


def is_initialized(demo_dir: Path) -> bool:
    return demo_dir.exists() and any(demo_dir.iterdir())


def patch_ocean_47(mode: str) -> None:
    d = DEMOS / "05_godot_ocean_waves"
    if not is_initialized(d):
        print("[ocean47] skipped (demos/05_godot_ocean_waves not initialized)")
        return

    changed = 0
    already = 0
    for rel in OCEAN_GLSL_FILES:
        p = d / rel
        if not p.exists():
            print(f"[ocean47] WARN missing {rel}")
            continue
        txt = p.read_text(encoding="utf-8")
        has_patch = "kit-godot47-fix" in txt
        if mode == "status":
            state = "APPLIED" if has_patch else "UPSTREAM (Godot 4.3)"
            print(f"  [ocean47] {rel}: {state}")
        elif mode == "apply":
            if has_patch:
                already += 1
            elif OCEAN_OLD in txt:
                p.write_text(txt.replace(OCEAN_OLD, OCEAN_NEW, 1), encoding="utf-8")
                changed += 1
            else:
                print(f"[ocean47] WARN unexpected layout in {rel}, skipped")
        elif mode == "revert":
            if has_patch and OCEAN_NEW in txt:
                p.write_text(txt.replace(OCEAN_NEW, OCEAN_OLD, 1), encoding="utf-8")
                changed += 1

    if mode in ("apply", "revert"):
        # Clear cached SPIR-V imports so Godot recompiles the compute shaders
        imp = d / ".godot" / "imported"
        if imp.exists():
            for f in imp.glob("*.glsl*"):
                f.unlink()
        print(f"[ocean47] {mode}: updated={changed}, unchanged={already}")


def install_debug_scenes(mode: str) -> None:
    # 1. SunshineClouds2 wrapper scene
    d1 = DEMOS / "01a_sunshine_clouds2"
    s1_gd = d1 / "kit_cloud_cam.gd"
    s1_tscn = d1 / "addons/SunshineClouds2/ExampleSceneKit.tscn"
    if is_initialized(d1):
        if mode == "status":
            print(f"  [debug] 01a_sunshine_clouds2 Showcase: {'INSTALLED' if s1_tscn.exists() else 'NOT INSTALLED'}")
        elif mode == "apply":
            shutil.copy2(DEBUG_SRC / "sunshine_clouds2_clean_cam.gd", s1_gd)
            orig = d1 / "addons/SunshineClouds2/ExampleScene.tscn"
            if orig.exists():
                lines = orig.read_text(encoding="utf-8").splitlines()
                lines.insert(2, '[ext_resource type="Script" path="res://kit_cloud_cam.gd" id="kit_cam_script"]')
                out = []
                for ln in lines:
                    out.append(ln)
                    if ln.startswith('[node name="Camera3D"'):
                        out.append('script = ExtResource("kit_cam_script")')
                s1_tscn.write_text("\n".join(out) + "\n", encoding="utf-8")
                print("[debug] installed demos/01a_sunshine_clouds2/addons/SunshineClouds2/ExampleSceneKit.tscn")
        elif mode == "revert":
            for f in (s1_gd, s1_tscn):
                if f.exists():
                    f.unlink()
            print("[debug] removed 01a_sunshine_clouds2 showcase wrapper")
    else:
        print("[debug] skipped 01a_sunshine_clouds2 (not initialized)")

    # 2. clayjohn volumetric clouds weather wrapper
    d1b = DEMOS / "01b_clayjohn_volumetric_clouds"
    s1b_gd = d1b / "kit_weather_cycle.gd"
    s1b_tscn = d1b / "ShowcaseKit.tscn"
    if is_initialized(d1b):
        if mode == "status":
            print(f"  [debug] 01b_clayjohn_volumetric_clouds Showcase: {'INSTALLED' if s1b_tscn.exists() else 'NOT INSTALLED'}")
        elif mode == "apply":
            shutil.copy2(DEBUG_SRC / "clayjohn_weather_cycle.gd", s1b_gd)
            s1b_tscn.write_text(
                '[gd_scene load_steps=2 format=3]\n'
                '[ext_resource type="Script" path="res://kit_weather_cycle.gd" id="1"]\n'
                '[node name="ShowcaseKit" type="Node3D"]\n'
                'script = ExtResource("1")\n',
                encoding="utf-8",
            )
            print("[debug] installed demos/01b_clayjohn_volumetric_clouds/ShowcaseKit.tscn")
        elif mode == "revert":
            for f in (s1b_gd, s1b_tscn):
                if f.exists():
                    f.unlink()
            print("[debug] removed 01b_clayjohn_volumetric_clouds showcase wrapper")
    else:
        print("[debug] skipped 01b_clayjohn_volumetric_clouds (not initialized)")

    # 3. Sky3D strictly-typed 24h timelapse wrapper
    d2 = DEMOS / "02_sky3d"
    s2_gd = d2 / "kit_sky_timelapse.gd"
    s2_tscn = d2 / "demo/Sky3DDemoKit.tscn"
    if is_initialized(d2):
        if mode == "status":
            print(f"  [debug] 02_sky3d 24h Timelapse: {'INSTALLED' if s2_tscn.exists() else 'NOT INSTALLED'}")
        elif mode == "apply":
            shutil.copy2(DEBUG_SRC / "sky3d_24h_timelapse.gd", s2_gd)
            orig = d2 / "demo/Sky3DDemo.tscn"
            if orig.exists():
                lines = orig.read_text(encoding="utf-8").splitlines()
                lines.insert(2, '[ext_resource type="Script" path="res://kit_sky_timelapse.gd" id="kit_sky_scr"]')
                out = []
                in_cm = False
                for ln in lines:
                    if ln.startswith('[node name="CameraManager"'):
                        in_cm = True
                    elif ln.startswith("[node "):
                        in_cm = False
                    if in_cm and ln.startswith("script = "):
                        out.append('script = ExtResource("kit_sky_scr")')
                    else:
                        out.append(ln)
                s2_tscn.write_text("\n".join(out) + "\n", encoding="utf-8")
                print("[debug] installed demos/02_sky3d/demo/Sky3DDemoKit.tscn")
        elif mode == "revert":
            for f in (s2_gd, s2_tscn):
                if f.exists():
                    f.unlink()
            print("[debug] removed 02_sky3d timelapse wrapper")
    else:
        print("[debug] skipped 02_sky3d (not initialized)")


def fix_eztree_lfs(mode: str) -> None:
    d4 = DEMOS / "04_ez_tree"
    if not is_initialized(d4):
        print("[eztree_lfs] skipped (demos/04_ez_tree not initialized)")
        return

    pointers = []
    for p in d4.rglob("*"):
        if ".git" in p.parts or "node_modules" in p.parts:
            continue
        if p.is_file() and p.stat().st_size < 300:
            try:
                head = p.read_text(encoding="utf-8", errors="ignore")
                if head.startswith("version https://git-lfs.github.com/spec/v1"):
                    pointers.append(p)
            except OSError:
                pass

    if mode == "status":
        print(f"  [eztree_lfs] unresolved Git LFS texture pointers: {len(pointers)}")
        return
    if mode == "revert":
        print("[eztree_lfs] revert is a no-op (textures remain intact)")
        return

    if not pointers:
        print("[eztree_lfs] OK: all ez-tree PBR textures are already resolved.")
        return

    print(f"[eztree_lfs] detected {len(pointers)} Git LFS texture pointer(s) in demos/04_ez_tree/...")
    if shutil.which("git-lfs"):
        res = subprocess.run(["git", "-C", str(d4), "lfs", "pull"], capture_output=True, text=True)
        if res.returncode == 0:
            print("[eztree_lfs] resolved via `git lfs pull`.")
            return
        print("[eztree_lfs] `git lfs pull` failed, falling back to direct media.githubusercontent.com download...")

    sha = subprocess.check_output(["git", "-C", str(d4), "rev-parse", "HEAD"], text=True).strip()
    ok = 0
    for p in pointers:
        rel = p.relative_to(d4).as_posix()
        url = f"https://media.githubusercontent.com/media/dgreenheck/ez-tree/{sha}/{rel}"
        try:
            with urllib.request.urlopen(url, timeout=20) as resp:
                data = resp.read()
            if len(data) > 300:
                p.write_bytes(data)
                ok += 1
        except Exception as exc:
            print(f"  WARN failed {rel}: {exc}", file=sys.stderr)
    print(f"[eztree_lfs] downloaded {ok}/{len(pointers)} real 1K PBR textures.")


def main() -> int:
    ap = argparse.ArgumentParser(description="Apply/revert compatibility patches for stylized-3d-env-shaders-kit")
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--status", action="store_true", help="Show patch & showcase status")
    g.add_argument("--apply", action="store_true", help="Apply patches and install debug showcase wrappers")
    g.add_argument("--revert", action="store_true", help="Remove kit patches and showcase wrappers")
    ap.add_argument("--only", choices=["ocean47", "debug", "eztree_lfs"], help="Run only one patch group")
    args = ap.parse_args()

    mode = "status" if args.status else ("apply" if args.apply else "revert")
    targets = [args.only] if args.only else ["ocean47", "debug", "eztree_lfs"]
    for t in targets:
        if t == "ocean47":
            patch_ocean_47(mode)
        elif t == "debug":
            install_debug_scenes(mode)
        elif t == "eztree_lfs":
            fix_eztree_lfs(mode)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
