# Stylized 3D Environment Shaders — 7-Layer Open-Source Debug Kit

> 风格化 3D 环境 Shader 完整 7 层开源工程调试工作台（Godot 4 + Three.js + WebGPU）
> 配套视频与图文整理自 [@BeyondTheBoxCN](https://x.com/BeyondTheBoxCN) · 全部 11 个实测开源仓库通过 Git Submodule 锁定精准 Commit，不重打包上游源码，尊重原作者版权与协议。

![7-Layer Stylized 3D Environment Shaders Preview](docs/cover_preview.jpg)

---

## 这是什么？（Why This Kit）

网上风格化 3D 环境着色器（体积云、昼夜天空、风吹草、树木、海浪、体积光、手绘笔触）往往散落在不同仓库里，拉下来经常遇到 **Git LFS 贴图丢失、Godot 4.7 报错、核显崩溃、默认相机卡在云层上方** 等杂坑。

本仓库把 **7 层共 11 个实测跑通的开源项目（合计 13,983★，源码全 MIT / zlib 可商用）** 整理成一个轻量级调试工作台（仓库本体 `< 1 MB`）：

- **按需浅克隆（`--depth 1`）**：通过 `.gitmodules` 锁定 11 个实测 Commit，可一键全拉，也可只拉你感兴趣的那 1 层（避免一次下载近 1 GB 无关文件）。
- **自动排坑脚本**：自动检测并补齐 `ez-tree` 的 40 张 Git LFS 1K PBR 贴图（即使本机没装 `git-lfs` 也能自动回退下载）。
- **可逆兼容补丁 & 调试场景**：内置 `GodotOceanWaves` 的 Godot 4.4–4.7 push constant 16 字节对齐修复脚本，以及 `Sky3D`（严格静态类型 24h 昼夜流逝）、`SunshineClouds2`（隐藏调试白块 + 云海视角）、`clayjohn`（自动天气过渡）无侵入演示包装场景。
- **跨平台一键启动菜单**：支持 macOS / Linux（`bash`）与 Windows（`PowerShell`），输入编号 `1–11` 直接运行对应工程或打开编辑器。

---

## 7 层工程总览与视频对照（Architecture & Demo Index）

| ID | 层级 | 仓库（请直接去原仓点 Star） | Stars (2026-12-06) | 协议（实读 LICENSE） | 引擎 / 硬件建议 | 对应视频 / 在线体验 |
|---:|---|---|---:|---|---|---|
| **1** | 01 体积云 | [Bonkahe/SunshineClouds2](https://github.com/Bonkahe/SunshineClouds2) | 646 | MIT | Godot 4.4+ Forward+（需独显） | 主帖 0:03 · Reply 1/7 |
| **2** | 01 体积云 | [clayjohn/godot-volumetric-cloud-demo](https://github.com/clayjohn/godot-volumetric-cloud-demo) | 366 | MIT | Godot 4 Forward+（建议独显） | Reply 1/7 |
| **3** | 02 昼夜天空 | [TokisanGames/Sky3D](https://github.com/TokisanGames/Sky3D) | 976 | MIT | Godot 4.3+（三渲染器兼容） | 主帖 0:07 · Reply 2/7 |
| **4** | 03 风吹草海 | [2Retr0/GodotGrass](https://github.com/2Retr0/GodotGrass) | 712 | MIT | Godot 4 Forward+（MultiMesh） | 主帖 0:10 · Reply 3/7 |
| **5** | 04 程序化树木 | [dgreenheck/ez-tree](https://github.com/dgreenheck/ez-tree) | 1,813 | MIT | Three.js WebGL（核显可跑） | 主帖 0:14 · Reply 4/7 |
| **6** | 05 FFT 海浪 | [2Retr0/GodotOceanWaves](https://github.com/2Retr0/GodotOceanWaves) | 3,372 | MIT | **Godot 4.3** Forward+（需独显，4.7 见补丁） | 主帖 0:17 · Reply 5/7 |
| **7** | 06 WebGPU 海岛 | [dgreenheck/tidewater](https://github.com/dgreenheck/tidewater) | 1,526 | MIT | 纯 WebGPU + WGSL（零框架，需支持 WebGPU） | 主帖 0:21 · Reply 6/7 · [在线试玩](https://dgreenheck.github.io/tidewater/) |
| **8** | 06 风格化着色器库 | [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | 4,259 | **源码 MIT** / 美术资产 CC-BY-NC-SA 4.0 | Godot 4（核显可跑） | 主帖 0:21 · Reply 6/7 |
| **9** | 06 体积光柱 | [Ameobea/three-good-godrays](https://github.com/Ameobea/three-good-godrays) | 239 | zlib | Three.js WebGL（核显可跑） | Reply 6/7 · [在线试玩](https://three-good-godrays.ameo.design) |
| **10** | 07 吉卜力世界 | [StarKnightt/summer-cycle](https://github.com/StarKnightt/summer-cycle) | 73 | MIT | Three.js（零外部资产，需桌面独显 + Chromium） | 主帖 0:24 · Reply 7/7 · [在线试玩](https://starknightt.github.io/summer-cycle/) |
| **11** | 07 油画/水彩笔触 | [SeloSlav/threejs-stylized-paint-shader](https://github.com/SeloSlav/threejs-stylized-paint-shader) | 1 | MIT | Three.js 0.185（零外部资产，核显可跑） | 主帖 0:24 · Reply 7/7 · [在线试玩](https://seloslav.github.io/threejs-stylized-paint-shader/) |

> **补位参考仓库（未列入 Submodule，可按需搭配）**：
> - 交互压草 + 编辑器笔刷种草：[IcterusGames/SimpleGrassTextured](https://github.com/IcterusGames/SimpleGrassTextured)（`589★` · MIT）
> - 轻量/风格化无限水体（无需计算着色器）：[Chrisknyfe/boujie_water_shader](https://github.com/Chrisknyfe/boujie_water_shader)（`191★` · MIT）

---

## 快速开始（Quickstart）

### 前置依赖
- **Git**（必须）；**Python 3.9+**（用于补丁与 `three-good-godrays` 静态服务）
- 跑 Godot 工程：**Godot 4.3+**（`GodotOceanWaves` 推荐 Godot 4.3；若用 Godot 4.4–4.7 请先运行下方补丁）
- 跑网页工程：**Node.js 18+**（`summer-cycle` 与 `threejs-stylized-paint-shader` 推荐配合 `pnpm` / `corepack`）

### macOS / Linux

```bash
# 1. 克隆工作台本体（< 1 MB，秒完成）
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 2. 按需拉取子模块（任选一种）
./scripts/setup.sh 3 5 11      # 只拉第 3、5、11 号工程（最轻量，核显即可跑）
./scripts/setup.sh web         # 只拉全部 5 个网页 Three.js / WebGPU 工程
./scripts/setup.sh godot       # 只拉全部 6 个 Godot 4 工程
./scripts/setup.sh all         # 一次性浅克隆全部 11 个工程 + 自动修 ez-tree LFS 贴图

# 3. 打开交互式启动菜单（或直接传编号运行）
./scripts/launch.sh
./scripts/launch.sh 5          # 直接启动 ez-tree 本地开发服
./scripts/launch.sh 3 --editor # 用 Godot 编辑器打开 Sky3D
```

### Windows (PowerShell)

```powershell
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 按需拉取（支持 all / godot / web 或指定编号 1..11）
.\scripts\setup.ps1 3 5 11

# 启动菜单或直接运行
.\scripts\launch.ps1
.\scripts\launch.ps1 5
.\scripts\launch.ps1 3 -Editor
```

> 若 Godot 不在系统 `PATH` 中，可临时指定路径：
> - macOS/Linux：`GODOT_BIN=/path/to/godot ./scripts/launch.sh 3`
> - Windows：`$env:GODOT_BIN = "C:\Tools\Godot_v4.3.exe"; .\scripts\launch.ps1 6`

---

## 补丁与调试场景管理（Patches & Showcase Helpers）

```bash
# 查看当前补丁与调试场景状态
python3 patches/apply_patches.py --status

# 仅安装无侵入调试场景（Sky3D 24h流逝 / SunshineClouds2 去白块视角 / clayjohn 天气循环）
python3 patches/apply_patches.py --apply --only debug

# 仅修复 ez-tree 的 40 张 Git LFS 1K PBR 贴图
python3 patches/apply_patches.py --apply --only eztree_lfs

# 若你在 Godot 4.4–4.7 上测试 GodotOceanWaves，应用 16 字节 push constant 对齐补丁
python3 patches/apply_patches.py --apply --only ocean47

# 一键还原所有修改回干净上游状态
python3 patches/apply_patches.py --revert
```

详细踩坑原因、核显报错说明与 Godot 4.7 排查见：[TROUBLESHOOTING.md](TROUBLESHOOTING.md)

---

## 路线组合建议（Recommended Stacks）

- **Godot 4 风格化开放世界**：组合 `01 (SunshineClouds2 / clayjohn)` + `02 (Sky3D)` + `03 (GodotGrass)` + `05 (GodotOceanWaves 或 boujie_water_shader)` + `06 (gdquest/godot-shaders)`
- **浏览器 3D / Three.js / WebGPU 交互作品**：组合 `04 (ez-tree 导 GLB)` + `06 (tidewater / three-good-godrays)` + `07 (summer-cycle / threejs-stylized-paint-shader)`

---

## 版权与开源协议说明（Licensing）

- 本仓库的启动脚本、补丁工具、调试 GDScript 与文档采用 **MIT License**（见 [LICENSE](LICENSE)）。
- `demos/` 下的 11 个上游项目均以 Git Submodule 形式直接指向原作者官方仓库，各自保留原始版权与开源协议；**特别提醒：`gdquest-demos/godot-shaders` 源码为 MIT，但自带 3D 模型与贴图为 CC-BY-NC-SA 4.0（非商用），上商业项目时务必只保留着色器代码并替换自产美术资产**。完整逐仓协议清单见 [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md)。

---

## English Quickstart

A lightweight, Git-submodule-based debug & showcase workbench curating **11 open-source stylized 3D environment shader projects** across **7 layers** (Clouds → Day/Night Sky → Wind Grass → Procedural Trees → Compute FFT Ocean → WebGPU Water & Godrays → Ghibli World & Real-Time Painterly Shaders).

```bash
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit
./scripts/setup.sh web         # or: godot | all | 3 5 11
./scripts/launch.sh            # interactive menu for demos 1-11
```

- Automatically resolves `dgreenheck/ez-tree` Git LFS PBR textures even without `git-lfs` installed.
- Includes a reversible GLSL push-constant 16-byte alignment patch (`patches/apply_patches.py --apply --only ocean47`) for running `2Retr0/GodotOceanWaves` on Godot 4.4–4.7, plus strictly-typed showcase scripts for `Sky3D`, `SunshineClouds2`, and `clayjohn/godot-volumetric-cloud-demo`.
- See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for GPU/driver notes and [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) for full upstream attribution.
