#!/usr/bin/env bash
# Interactive launcher for stylized-3d-env-shaders-kit (macOS / Linux)
# Usage:
#   ./scripts/launch.sh            # Interactive menu
#   ./scripts/launch.sh 5          # Launch demo #5 directly
#   ./scripts/launch.sh 3 --editor # Open Godot demo #3 in the Godot editor instead of player
#   GODOT_BIN=/path/to/godot ./scripts/launch.sh 6
set -euo pipefail

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$KIT_ROOT"

find_godot() {
  if [ -n "${GODOT_BIN:-}" ] && [ -x "$GODOT_BIN" ]; then
    echo "$GODOT_BIN"; return 0
  fi
  for cand in \
    "$(command -v godot 2>/dev/null || true)" \
    "$(command -v godot4 2>/dev/null || true)" \
    "/Applications/Godot.app/Contents/MacOS/Godot" \
    "/Applications/Godot_mono.app/Contents/MacOS/Godot"; do
    if [ -n "$cand" ] && [ -x "$cand" ]; then
      echo "$cand"; return 0
    fi
  done
  return 1
}

ensure_init() {
  local dir="$1"
  local id="$2"
  if [ ! -d "$dir" ] || [ -z "$(ls -A "$dir" 2>/dev/null)" ]; then
    echo "Demo $id ($dir) is not initialized yet."
    echo "Run: ./scripts/setup.sh $id"
    exit 1
  fi
}

run_godot_demo() {
  local id="$1"
  local proj="$2"
  local scene="$3"
  local mode="${4:-play}"
  ensure_init "$proj" "$id"
  local gbin
  if ! gbin="$(find_godot)"; then
    echo "ERROR: Godot 4 executable not found." >&2
    echo "Install Godot 4 or pass GODOT_BIN=/path/to/godot ./scripts/launch.sh $id" >&2
    exit 1
  fi
  echo "==> Using Godot: $gbin ($("$gbin" --version 2>/dev/null | head -n1))"
  if [ "$mode" = "editor" ]; then
    exec "$gbin" --path "$proj" -e "$scene"
  else
    exec "$gbin" --path "$proj" "$scene"
  fi
}

run_web_demo() {
  local id="$1"
  local dir="$2"
  local cmd="$3"
  local url="$4"
  ensure_init "$dir" "$id"
  if [ ! -d "$dir/node_modules" ] && [ "$id" -ne 9 ]; then
    echo "Dependencies missing in $dir. Run: ./scripts/setup.sh $id" >&2
    exit 1
  fi
  echo "==> Starting demo #$id at $url (Ctrl+C to stop)..."
  (cd "$dir" && eval "$cmd")
}

print_menu() {
  cat <<'EOF'
====================================================================
  7-Layer Stylized 3D Environment Shaders — Interactive Launcher
====================================================================
  [Layer 1: Volumetric Clouds]
   1) Bonkahe/SunshineClouds2              (Godot 4.4+ Forward+ | dGPU)
   2) clayjohn/godot-volumetric-cloud-demo (Godot 4 Forward+    | dGPU)

  [Layer 2: 24h Atmospheric Day/Night Sky]
   3) TokisanGames/Sky3D                   (Godot 4.3+          | 24h Timelapse)

  [Layer 3: Ghost-of-Tsushima Per-Blade Wind Grass]
   4) 2Retr0/GodotGrass                    (Godot 4 Forward+    | MultiMesh)

  [Layer 4: Procedural 3D Trees & GLB Export]
   5) dgreenheck/ez-tree                   (Three.js WebGL      | http://127.0.0.1:5173)

  [Layer 5: 1024x1024 Compute Shader FFT Ocean]
   6) 2Retr0/GodotOceanWaves               (Godot 4.3 Forward+  | dGPU, see 4.7 patch)

  [Layer 6: WebGPU Island + Stylized Shaders + Volumetric Godrays]
   7) dgreenheck/tidewater                 (Pure WebGPU/WGSL    | http://127.0.0.1:5189/?fly)
   8) gdquest-demos/godot-shaders          (Godot 4             | Waterfall / WindTrees)
   9) Ameobea/three-good-godrays           (Three.js WebGL      | http://127.0.0.1:5233/#dirlight)

  [Layer 7: Ghibli Procedural World + Real-Time Oil/Gouache Shader]
  10) StarKnightt/summer-cycle             (Three.js WebGL      | dGPU, http://127.0.0.1:5421/?autoplay=1)
  11) SeloSlav/threejs-stylized-paint-shader (Three.js 0.185    | http://127.0.0.1:5174)
====================================================================
EOF
}

CHOICE="${1:-}"
MODE="play"
if [ "${2:-}" = "--editor" ] || [ "${2:-}" = "-e" ]; then
  MODE="editor"
fi

if [ -z "$CHOICE" ]; then
  print_menu
  read -r -p "Select demo [1-11] (or q to quit): " CHOICE
fi

case "$CHOICE" in
  q|Q) exit 0 ;;
  1)
    SCENE="res://addons/SunshineClouds2/ExampleScene.tscn"
    [ -f "demos/01a_sunshine_clouds2/addons/SunshineClouds2/ExampleSceneKit.tscn" ] && SCENE="res://addons/SunshineClouds2/ExampleSceneKit.tscn"
    run_godot_demo 1 "demos/01a_sunshine_clouds2" "$SCENE" "$MODE"
    ;;
  2)
    SCENE="res://Main.tscn"
    [ -f "demos/01b_clayjohn_volumetric_clouds/ShowcaseKit.tscn" ] && SCENE="res://ShowcaseKit.tscn"
    run_godot_demo 2 "demos/01b_clayjohn_volumetric_clouds" "$SCENE" "$MODE"
    ;;
  3)
    SCENE="res://demo/Sky3DDemo.tscn"
    [ -f "demos/02_sky3d/demo/Sky3DDemoKit.tscn" ] && SCENE="res://demo/Sky3DDemoKit.tscn"
    run_godot_demo 3 "demos/02_sky3d" "$SCENE" "$MODE"
    ;;
  4)
    run_godot_demo 4 "demos/03_godot_grass" "res://main.tscn" "$MODE"
    ;;
  5)
    run_web_demo 5 "demos/04_ez_tree" "npx vite --config vite.app.config.js --host 127.0.0.1 --port 5173" "http://127.0.0.1:5173/"
    ;;
  6)
    echo "NOTE: GodotOceanWaves targets Godot 4.3 (discrete GPU)."
    echo "      On Godot 4.4-4.7, first run: python3 patches/apply_patches.py --apply --only ocean47"
    run_godot_demo 6 "demos/05_godot_ocean_waves" "res://main.tscn" "$MODE"
    ;;
  7)
    run_web_demo 7 "demos/06a_tidewater_webgpu" "npx vite --host 127.0.0.1 --port 5189" "http://127.0.0.1:5189/  (add ?fly for free-cam)"
    ;;
  8)
    run_godot_demo 8 "demos/06b_gdquest_godot_shaders/godot" "res://Main/DemoSelector.tscn" "$MODE"
    ;;
  9)
    ensure_init "demos/06c_three_good_godrays" 9
    if [ ! -f "demos/06c_three_good_godrays/public/demo/index.html" ]; then
      echo "Building static godrays demo..."
      (cd "demos/06c_three_good_godrays" && mkdir -p public/demo && npm run copy-files && npm run build:js)
    fi
    echo "==> Serving three-good-godrays at http://127.0.0.1:5233/#dirlight (also try #pointlight and #sponza)"
    python3 -m http.server 5233 --bind 127.0.0.1 --directory "demos/06c_three_good_godrays/public/demo"
    ;;
  10)
    run_web_demo 10 "demos/07a_summer_cycle_ghibli" "npx vite --host 127.0.0.1 --port 5421" "http://127.0.0.1:5421/?autoplay=1"
    ;;
  11)
    run_web_demo 11 "demos/07b_threejs_paint_shader" "npx vite --host 127.0.0.1 --port 5174 --strictPort" "http://127.0.0.1:5174/"
    ;;
  *)
    echo "Invalid selection: $CHOICE (expected 1-11)" >&2
    exit 1
    ;;
esac
