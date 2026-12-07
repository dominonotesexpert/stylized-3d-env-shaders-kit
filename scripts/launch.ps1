<#
.SYNOPSIS
  Interactive launcher for stylized-3d-env-shaders-kit (Windows PowerShell).
.EXAMPLE
  .\scripts\launch.ps1
  .\scripts\launch.ps1 5
  .\scripts\launch.ps1 3 -Editor
#>
param(
  [string]$Choice = "",
  [switch]$Editor
)

$ErrorActionPreference = "Stop"
$KitRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $KitRoot

function Find-Godot {
  if ($env:GODOT_BIN -and (Test-Path $env:GODOT_BIN)) { return $env:GODOT_BIN }
  foreach ($cmd in @("godot", "godot4")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) { return $found.Source }
  }
  return $null
}

function Ensure-Init($Dir, $Id) {
  if (-not (Test-Path $Dir) -or ((Get-ChildItem -Force $Dir | Measure-Object).Count -eq 0)) {
    throw "Demo $Id ($Dir) is not initialized yet. Run: .\scripts\setup.ps1 $Id"
  }
}

function Run-Godot($Id, $Proj, $Scene) {
  Ensure-Init $Proj $Id
  $gbin = Find-Godot
  if (-not $gbin) {
    throw "Godot 4 executable not found in PATH. Set `$env:GODOT_BIN = 'C:\path\to\Godot.exe' and retry."
  }
  Write-Host "==> Using Godot: $gbin" -ForegroundColor Cyan
  if ($Editor) { & $gbin --path $Proj -e $Scene }
  else { & $gbin --path $Proj $Scene }
}

if (-not $Choice) {
  Write-Host "===================================================================="
  Write-Host "  7-Layer Stylized 3D Environment Shaders — Interactive Launcher"
  Write-Host "===================================================================="
  Write-Host "   1) Bonkahe/SunshineClouds2              (Godot 4.4+ Forward+)"
  Write-Host "   2) clayjohn/godot-volumetric-cloud-demo (Godot 4 Forward+)"
  Write-Host "   3) TokisanGames/Sky3D                   (Godot 4.3+ 24h Sky)"
  Write-Host "   4) 2Retr0/GodotGrass                    (Godot 4 MultiMesh Grass)"
  Write-Host "   5) dgreenheck/ez-tree                   (Three.js -> :5173)"
  Write-Host "   6) 2Retr0/GodotOceanWaves               (Godot 4.3 FFT Ocean)"
  Write-Host "   7) dgreenheck/tidewater                 (WebGPU   -> :5189)"
  Write-Host "   8) gdquest-demos/godot-shaders          (Godot 4 Shaders)"
  Write-Host "   9) Ameobea/three-good-godrays           (Three.js -> :5233)"
  Write-Host "  10) StarKnightt/summer-cycle             (Three.js -> :5421)"
  Write-Host "  11) SeloSlav/threejs-stylized-paint-shader (Three.js -> :5174)"
  Write-Host "===================================================================="
  $Choice = Read-Host "Select demo [1-11] (or q to quit)"
}

switch ($Choice) {
  "q"  { exit 0 }
  "1"  {
    $sc = if (Test-Path "demos/01a_sunshine_clouds2/addons/SunshineClouds2/ExampleSceneKit.tscn") { "res://addons/SunshineClouds2/ExampleSceneKit.tscn" } else { "res://addons/SunshineClouds2/ExampleScene.tscn" }
    Run-Godot 1 "demos/01a_sunshine_clouds2" $sc
  }
  "2"  {
    $sc = if (Test-Path "demos/01b_clayjohn_volumetric_clouds/ShowcaseKit.tscn") { "res://ShowcaseKit.tscn" } else { "res://Main.tscn" }
    Run-Godot 2 "demos/01b_clayjohn_volumetric_clouds" $sc
  }
  "3"  {
    $sc = if (Test-Path "demos/02_sky3d/demo/Sky3DDemoKit.tscn") { "res://demo/Sky3DDemoKit.tscn" } else { "res://demo/Sky3DDemo.tscn" }
    Run-Godot 3 "demos/02_sky3d" $sc
  }
  "4"  { Run-Godot 4 "demos/03_godot_grass" "res://main.tscn" }
  "5"  { Ensure-Init "demos/04_ez_tree" 5; Push-Location "demos/04_ez_tree"; try { npx vite --config vite.app.config.js --host 127.0.0.1 --port 5173 } finally { Pop-Location } }
  "6"  { Run-Godot 6 "demos/05_godot_ocean_waves" "res://main.tscn" }
  "7"  { Ensure-Init "demos/06a_tidewater_webgpu" 7; Push-Location "demos/06a_tidewater_webgpu"; try { npx vite --host 127.0.0.1 --port 5189 } finally { Pop-Location } }
  "8"  { Run-Godot 8 "demos/06b_gdquest_godot_shaders/godot" "res://Main/DemoSelector.tscn" }
  "9"  {
    Ensure-Init "demos/06c_three_good_godrays" 9
    Write-Host "==> Open http://127.0.0.1:5233/#dirlight (or #pointlight / #sponza)" -ForegroundColor Green
    python -m http.server 5233 --bind 127.0.0.1 --directory "demos/06c_three_good_godrays/public/demo"
  }
  "10" { Ensure-Init "demos/07a_summer_cycle_ghibli" 10; Push-Location "demos/07a_summer_cycle_ghibli"; try { npx vite --host 127.0.0.1 --port 5421 } finally { Pop-Location } }
  "11" { Ensure-Init "demos/07b_threejs_paint_shader" 11; Push-Location "demos/07b_threejs_paint_shader"; try { npx vite --host 127.0.0.1 --port 5174 --strictPort } finally { Pop-Location } }
  default { throw "Invalid selection: $Choice" }
}
