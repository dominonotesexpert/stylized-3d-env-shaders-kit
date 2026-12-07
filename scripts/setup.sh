#!/usr/bin/env bash
# Setup helper for stylized-3d-env-shaders-kit (macOS / Linux)
# Usage:
#   ./scripts/setup.sh all            # Pull all 11 submodules (shallow), fix ez-tree LFS, install web deps
#   ./scripts/setup.sh godot          # Pull only the 6 Godot 4 demos
#   ./scripts/setup.sh web            # Pull only the 5 Three.js / WebGPU demos + install npm/pnpm deps
#   ./scripts/setup.sh 1 5 10         # Pull specific demo IDs (1..11)
#   ./scripts/setup.sh --no-install 4 # Pull without running npm/pnpm install
set -euo pipefail

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$KIT_ROOT"

DEMO_PATHS=(
  ""
  "demos/01a_sunshine_clouds2"
  "demos/01b_clayjohn_volumetric_clouds"
  "demos/02_sky3d"
  "demos/03_godot_grass"
  "demos/04_ez_tree"
  "demos/05_godot_ocean_waves"
  "demos/06a_tidewater_webgpu"
  "demos/06b_gdquest_godot_shaders"
  "demos/06c_three_good_godrays"
  "demos/07a_summer_cycle_ghibli"
  "demos/07b_threejs_paint_shader"
)

DEMO_TYPES=(
  ""
  "godot" "godot" "godot" "godot" "web" "godot" "web" "godot" "web" "web" "web"
)

INSTALL_WEB=1
APPLY_DEBUG=1
SELECTED=()

show_help() {
  cat <<'EOF'
Stylized 3D Environment Shaders Kit — Setup (macOS / Linux)

Demo IDs:
   1  [Godot 4]  Bonkahe/SunshineClouds2              (Layer 1: Compute Volumetric Clouds)
   2  [Godot 4]  clayjohn/godot-volumetric-cloud-demo (Layer 1: Raymarched Sky Clouds)
   3  [Godot 4]  TokisanGames/Sky3D                   (Layer 2: 24h Day/Night Sky)
   4  [Godot 4]  2Retr0/GodotGrass                    (Layer 3: Per-Blade Wind Grass)
   5  [Web]      dgreenheck/ez-tree                   (Layer 4: Procedural 3D Trees)
   6  [Godot 4]  2Retr0/GodotOceanWaves               (Layer 5: 1024x1024 FFT Ocean)
   7  [WebGPU]   dgreenheck/tidewater                 (Layer 6: Pure WebGPU/WGSL Island)
   8  [Godot 4]  gdquest-demos/godot-shaders          (Layer 6: Waterfall & Wind Trees)
   9  [Web]      Ameobea/three-good-godrays           (Layer 6: Volumetric Godrays)
  10  [Web]      StarKnightt/summer-cycle             (Layer 7: Procedural Ghibli World)
  11  [Web]      SeloSlav/threejs-stylized-paint-shader (Layer 7: Oil/Gouache Shader)

Examples:
  ./scripts/setup.sh all
  ./scripts/setup.sh godot
  ./scripts/setup.sh web
  ./scripts/setup.sh 3 5 11
  ./scripts/setup.sh --no-install 5
EOF
}

if [ $# -eq 0 ]; then
  show_help
  exit 0
fi

for arg in "$@"; do
  case "$arg" in
    -h|--help) show_help; exit 0 ;;
    --no-install) INSTALL_WEB=0 ;;
    --no-debug) APPLY_DEBUG=0 ;;
    all) SELECTED=(1 2 3 4 5 6 7 8 9 10 11) ;;
    godot) SELECTED+=(1 2 3 4 6 8) ;;
    web) SELECTED+=(5 7 9 10 11) ;;
    [1-9]|10|11) SELECTED+=("$arg") ;;
    *) echo "Unknown argument: $arg" >&2; show_help; exit 1 ;;
  esac
done

# Deduplicate selected IDs
UNIQUE_IDS=()
for id in "${SELECTED[@]}"; do
  found=0
  for u in "${UNIQUE_IDS[@]+"${UNIQUE_IDS[@]}"}"; do
    [ "$u" = "$id" ] && found=1 && break
  done
  [ "$found" -eq 0 ] && UNIQUE_IDS+=("$id")
done

echo "==> Pulling ${#UNIQUE_IDS[@]} submodule(s) (shallow clone)..."
PATHS_TO_INIT=()
for id in "${UNIQUE_IDS[@]}"; do
  PATHS_TO_INIT+=("${DEMO_PATHS[$id]}")
done

git submodule sync -- "${PATHS_TO_INIT[@]}"
if command -v git-lfs >/dev/null 2>&1; then
  git submodule update --init --depth 1 -- "${PATHS_TO_INIT[@]}"
else
  echo "  (git-lfs not found in PATH — skipping LFS smudge during checkout; ez-tree textures will be fetched via HTTPS)"
  GIT_LFS_SKIP_SMUDGE=1 git -c filter.lfs.smudge=cat -c filter.lfs.process= -c filter.lfs.required=false \
    submodule update --init --depth 1 -- "${PATHS_TO_INIT[@]}"
fi

# Auto-fix ez-tree LFS textures if demo 5 was selected
for id in "${UNIQUE_IDS[@]}"; do
  if [ "$id" -eq 5 ]; then
    echo "==> Checking ez-tree Git LFS 1K PBR textures..."
    python3 patches/apply_patches.py --apply --only eztree_lfs
  fi
done

# Install optional showcase/debug wrappers for initialized Godot demos
if [ "$APPLY_DEBUG" -eq 1 ]; then
  echo "==> Installing non-destructive showcase/debug scenes (Sky3D / SunshineClouds2 / clayjohn)..."
  python3 patches/apply_patches.py --apply --only debug
fi

# Install Node dependencies for selected Web demos
if [ "$INSTALL_WEB" -eq 1 ]; then
  for id in "${UNIQUE_IDS[@]}"; do
    if [ "${DEMO_TYPES[$id]}" = "web" ]; then
      p="${DEMO_PATHS[$id]}"
      echo "==> Installing Web dependencies for $p..."
      if [ "$id" -eq 10 ] || [ "$id" -eq 11 ]; then
        if command -v pnpm >/dev/null 2>&1; then
          (cd "$p" && pnpm install)
        elif command -v corepack >/dev/null 2>&1; then
          (cd "$p" && corepack pnpm install)
        else
          echo "  WARN: pnpm not found; trying npm install for $p"
          (cd "$p" && npm install)
        fi
      else
        (cd "$p" && npm install)
      fi
      # Build three-good-godrays demo bundle if public/demo/index.html is missing
      if [ "$id" -eq 9 ] && [ ! -f "$p/public/demo/index.html" ]; then
        echo "  Building three-good-godrays static demo bundle..."
        (cd "$p" && mkdir -p public/demo && npm run copy-files && npm run build:js)
      fi
    fi
  done
fi

echo ""
echo "Setup complete! Run './scripts/launch.sh' to open any demo interactively."
echo "Tip: If running 05_godot_ocean_waves on Godot 4.4-4.7, see patches/godot_ocean_waves_47_fix/README.md"
