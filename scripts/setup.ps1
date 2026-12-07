<#
.SYNOPSIS
  Setup helper for stylized-3d-env-shaders-kit (Windows PowerShell).
.EXAMPLE
  .\scripts\setup.ps1 all
  .\scripts\setup.ps1 godot
  .\scripts\setup.ps1 web
  .\scripts\setup.ps1 3 5 11
#>
param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$Targets
)

$ErrorActionPreference = "Stop"
$KitRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $KitRoot

$DemoMap = @{
  "1"  = @{ Path = "demos/01a_sunshine_clouds2";           Type = "godot" }
  "2"  = @{ Path = "demos/01b_clayjohn_volumetric_clouds"; Type = "godot" }
  "3"  = @{ Path = "demos/02_sky3d";                       Type = "godot" }
  "4"  = @{ Path = "demos/03_godot_grass";                 Type = "godot" }
  "5"  = @{ Path = "demos/04_ez_tree";                     Type = "web"   }
  "6"  = @{ Path = "demos/05_godot_ocean_waves";           Type = "godot" }
  "7"  = @{ Path = "demos/06a_tidewater_webgpu";           Type = "web"   }
  "8"  = @{ Path = "demos/06b_gdquest_godot_shaders";      Type = "godot" }
  "9"  = @{ Path = "demos/06c_three_good_godrays";         Type = "web"   }
  "10" = @{ Path = "demos/07a_summer_cycle_ghibli";        Type = "web"   }
  "11" = @{ Path = "demos/07b_threejs_paint_shader";       Type = "web"   }
}

if (-not $Targets -or $Targets.Count -eq 0 -or $Targets -contains "-h" -or $Targets -contains "--help") {
  Write-Host "Usage: .\scripts\setup.ps1 [all | godot | web | 1..11] [-NoInstall]"
  Write-Host "  1  SunshineClouds2 (Godot)        7  tidewater (WebGPU)"
  Write-Host "  2  clayjohn clouds (Godot)        8  gdquest/godot-shaders (Godot)"
  Write-Host "  3  Sky3D (Godot)                  9  three-good-godrays (Web)"
  Write-Host "  4  GodotGrass (Godot)            10  summer-cycle (Web)"
  Write-Host "  5  ez-tree (Web)                 11  threejs-stylized-paint-shader (Web)"
  Write-Host "  6  GodotOceanWaves (Godot)"
  exit 0
}

$NoInstall = $false
$Ids = New-Object System.Collections.Generic.List[string]
foreach ($t in $Targets) {
  switch ($t.ToLower()) {
    "--no-install" { $NoInstall = $true }
    "-noinstall"   { $NoInstall = $true }
    "all"          { "1","2","3","4","5","6","7","8","9","10","11" | ForEach-Object { $Ids.Add($_) } }
    "godot"        { "1","2","3","4","6","8" | ForEach-Object { $Ids.Add($_) } }
    "web"          { "5","7","9","10","11" | ForEach-Object { $Ids.Add($_) } }
    default {
      if ($DemoMap.ContainsKey($t)) { $Ids.Add($t) }
      else { throw "Unknown target: $t" }
    }
  }
}

$UniqueIds = $Ids | Select-Object -Unique
$Paths = $UniqueIds | ForEach-Object { $DemoMap[$_].Path }

Write-Host "==> Initializing $($UniqueIds.Count) submodule(s) (shallow)..." -ForegroundColor Cyan
git submodule sync -- @Paths
if (Get-Command git-lfs -ErrorAction SilentlyContinue) {
  git submodule update --init --depth 1 -- @Paths
} else {
  Write-Host "  (git-lfs not found — skipping LFS smudge during checkout; ez-tree textures will be fetched via HTTPS)" -ForegroundColor Yellow
  $env:GIT_LFS_SKIP_SMUDGE = "1"
  git -c filter.lfs.smudge=cat -c filter.lfs.process= -c filter.lfs.required=false submodule update --init --depth 1 -- @Paths
}

$PyCmd = if (Get-Command python -ErrorAction SilentlyContinue) { "python" } elseif (Get-Command py -ErrorAction SilentlyContinue) { "py" } else { $null }
if ($PyCmd) {
  if ($UniqueIds -contains "5") {
    Write-Host "==> Checking ez-tree Git LFS 1K PBR textures..." -ForegroundColor Cyan
    & $PyCmd patches/apply_patches.py --apply --only eztree_lfs
  }
  Write-Host "==> Installing showcase/debug GDScript helpers..." -ForegroundColor Cyan
  & $PyCmd patches/apply_patches.py --apply --only debug
}

if (-not $NoInstall) {
  foreach ($id in $UniqueIds) {
    if ($DemoMap[$id].Type -eq "web") {
      $p = $DemoMap[$id].Path
      Write-Host "==> Installing Web dependencies for $p..." -ForegroundColor Cyan
      Push-Location $p
      try {
        if ($id -eq "10" -or $id -eq "11") {
          if (Get-Command pnpm -ErrorAction SilentlyContinue) { pnpm install }
          else { npm install }
        } else {
          npm install
        }
        if ($id -eq "9" -and -not (Test-Path "public/demo/index.html")) {
          New-Item -ItemType Directory -Force -Path "public/demo" | Out-Null
          npm run copy-files
          npm run build:js
        }
      } finally {
        Pop-Location
      }
    }
  }
}

Write-Host "`nSetup complete! Run '.\scripts\launch.ps1' to open any demo." -ForegroundColor Green
