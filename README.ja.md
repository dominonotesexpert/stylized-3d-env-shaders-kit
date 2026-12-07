# スタイライズド 3D 環境シェーダー 7層オープンソース検証キット

<p align="center">
  <a href="README.md">English</a> | <a href="README.zh-CN.md">简体中文</a> | <strong>日本語</strong> | <a href="README.ko.md">한국어</a>
</p>

> **Godot 4 + Three.js + WebGPU** によるスタイライズド 3D 環境シェーダーの **7層・全 11 リポジトリ（累計 13,983★・コードはすべて MIT / zlib 商用利用可）** をまとめた軽量デバッグ＆検証ワークベンチです。
>
> 実機動画＆技術解説：[@BeyondTheBoxCN](https://x.com/BeyondTheBoxCN) · すべてのアップストリームプロジェクトは Git Submodule により検証済みコミットへ直接リンクされており、元ソースの再配布やライセンス改変は行いません。

![7-Layer Stylized 3D Environment Shaders Preview](docs/cover_preview.jpg)

---

## このキットの特徴

ボリュメトリッククラウド、24時間昼夜スカイ、風に揺れる草、プロシージャル樹木、FFT リアルタイム海面、ゴッドレイ、絵画調ブラシストロークなどのオープンソース実装は各所に点在しており、手動でクローンすると **Git LFS テクスチャ欠損・Godot 4.7 での Push Constant エラー・内蔵 GPU（MoltenVK）でのクラッシュ・デモシーン内のデバッグ用白キューブ残存** といった環境トラブルに頻繁に遭遇します。

本リポジトリ本体は **`1 MB 未満`** の軽量構成のまま、11 個の検証済みデモを安全かつスムーズに手元で試せる仕組みを提供します：

- **必要な層だけシャロークローン（`--depth 1`）**：`.gitmodules` で検証済みコミットを固定。全 11 件の一括取得も、気になる 1 層だけの個別取得も可能です。
- **`ez-tree` の Git LFS テクスチャ自動復旧**：`04_ez_tree` 内の未解決 130 バイト LFS ポインタを自動検出し、`git lfs pull` または HTTPS 直接ダウンロードで 1K PBR 樹皮・葉テクスチャ 40 枚を自動補完します（`git-lfs` 未導入環境でも動作）。
- **元に戻せる互換パッチ＆デバッグ用ラッパーシーン**：`GodotOceanWaves` を Godot 4.4〜4.7 で動かすための 16 バイト Push Constant アライメントパッチ（`patches/apply_patches.py --apply --only ocean47`）と、`Sky3D`（厳格な静的型付け 24h タイムラプス）、`SunshineClouds2`（デバッグ白キューブ非表示＋雲海カメラ）、`clayjohn`（自動天候変化）の非破壊ラッパーシーンを同梱。
- **クロスプラットフォーム一発ランチャー**：macOS / Linux（`bash`）および Windows（`PowerShell`）対応の対話メニュー（`1〜11`）で、Web デモ起動や Godot エディタ直接起動（`--editor` / `-Editor`）が行えます。

---

## 7層アーキテクチャ＆デモ一覧

| ID | レイヤー | アップストリーム（ぜひ元リポジトリに Star を！） | Stars (2026-12-06) | 確認済みライセンス | エンジン・GPU 目安 | 動画 / オンライン体験 |
|---:|---|---|---:|---|---|---|
| **1** | 01 ボリュメトリック雲 | [Bonkahe/SunshineClouds2](https://github.com/Bonkahe/SunshineClouds2) | 646 | MIT | Godot 4.4+ Forward+（dGPU 推奨） | メイン 0:03 · Reply 1/7 |
| **2** | 01 ボリュメトリック雲 | [clayjohn/godot-volumetric-cloud-demo](https://github.com/clayjohn/godot-volumetric-cloud-demo) | 366 | MIT | Godot 4 Forward+（dGPU 推奨） | Reply 1/7 |
| **3** | 02 24時間昼夜スカイ | [TokisanGames/Sky3D](https://github.com/TokisanGames/Sky3D) | 976 | MIT | Godot 4.3+（全レンダラー対応） | メイン 0:07 · Reply 2/7 |
| **4** | 03 風になびく草原 | [2Retr0/GodotGrass](https://github.com/2Retr0/GodotGrass) | 712 | MIT | Godot 4 Forward+（MultiMesh） | メイン 0:10 · Reply 3/7 |
| **5** | 04 プロシージャル樹木 | [dgreenheck/ez-tree](https://github.com/dgreenheck/ez-tree) | 1,813 | MIT | Three.js WebGL（内蔵 GPU 可） | メイン 0:14 · Reply 4/7 |
| **6** | 05 FFT リアルタイム海面 | [2Retr0/GodotOceanWaves](https://github.com/2Retr0/GodotOceanWaves) | 3,372 | MIT | **Godot 4.3** Forward+（dGPU 必須・4.7 はパッチ参照） | メイン 0:17 · Reply 5/7 |
| **7** | 06 WebGPU 熱帯の海島 | [dgreenheck/tidewater](https://github.com/dgreenheck/tidewater) | 1,526 | MIT | 純 WebGPU + WGSL（フレームワーク不使用） | メイン 0:21 · Reply 6/7 · [デモ](https://dgreenheck.github.io/tidewater/) |
| **8** | 06 スタイライズド集 | [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | 4,259 | **コード MIT** / 素材 CC-BY-NC-SA 4.0 | Godot 4（内蔵 GPU 可） | メイン 0:21 · Reply 6/7 |
| **9** | 06 ボリュメトリック光柱 | [Ameobea/three-good-godrays](https://github.com/Ameobea/three-good-godrays) | 239 | zlib | Three.js WebGL（内蔵 GPU 可） | Reply 6/7 · [デモ](https://three-good-godrays.ameo.design) |
| **10** | 07 ジブリ調ワールド | [StarKnightt/summer-cycle](https://github.com/StarKnightt/summer-cycle) | 73 | MIT | Three.js（外部アセット 0・dGPU＋Chromium 推奨） | メイン 0:24 · Reply 7/7 · [デモ](https://starknightt.github.io/summer-cycle/) |
| **11** | 07 油彩・ガッシュ調 | [SeloSlav/threejs-stylized-paint-shader](https://github.com/SeloSlav/threejs-stylized-paint-shader) | 1 | MIT | Three.js 0.185（外部アセット 0・内蔵 GPU 可） | メイン 0:24 · Reply 7/7 · [デモ](https://seloslav.github.io/threejs-stylized-paint-shader/) |

> **任意の補助リポジトリ（Submodule 対象外・用途別のおすすめ）**：
> - プレイヤー踏み倒し対応＆ブラシ植生：[IcterusGames/SimpleGrassTextured](https://github.com/IcterusGames/SimpleGrassTextured)（`589★`・MIT）
> - Compute Shader 不要の軽量・コースティクス水面：[Chrisknyfe/boujie_water_shader](https://github.com/Chrisknyfe/boujie_water_shader)（`191★`・MIT）

---

## クイックスタート

### 動作要件
- **Git**（必須）、**Python 3.9+**（パッチ適用・`three-good-godrays` のローカル配信に使用）
- Godot デモ用：**Godot 4.3+**（`GodotOceanWaves` の実測基準は **Godot 4.3**。Godot 4.4〜4.7 で試す場合は下記パッチを参照）
- Web デモ用：**Node.js 18+**（`#10` と `#11` は `pnpm` / `corepack` 推奨）

### macOS / Linux

```bash
# 1. 軽量ワークベンチ本体をクローン（1 MB 未満）
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 2. 必要なデモだけ浅く取得（用途に合わせて選択）
./scripts/setup.sh 3 5 11      # 内蔵 GPU でも軽快に動く入門セット
./scripts/setup.sh web         # Web 系 5 デモを取得＋依存インストール
./scripts/setup.sh godot       # Godot 4 系 6 デモを取得＋デバッグシーン導入
./scripts/setup.sh all         # 全 11 デモを取得＋ez-tree の LFS テクスチャ自動修復

# 3. 対話メニューまたは ID 指定で起動
./scripts/launch.sh
./scripts/launch.sh 5          # ez-tree ローカル開発サーバーを起動
./scripts/launch.sh 3 --editor # Sky3D を Godot エディタで直接開く
```

### Windows (PowerShell)

```powershell
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 対象を選んでセットアップ（all | godot | web | 1..11）
.\scripts\setup.ps1 3 5 11

# メニューまたは ID 指定で起動
.\scripts\launch.ps1
.\scripts\launch.ps1 5
.\scripts\launch.ps1 3 -Editor
```

> Godot が `PATH` に通っていない場合は `GODOT_BIN` を指定して起動できます：
> - macOS / Linux：`GODOT_BIN=/path/to/godot ./scripts/launch.sh 3`
> - Windows：`$env:GODOT_BIN = "C:\Tools\Godot_v4.3.exe"; .\scripts\launch.ps1 6`

---

## パッチ＆デバッグ用シーンの管理

```bash
# 現在の適用状況を確認
python3 patches/apply_patches.py --status

# 非破壊デバッグ用ラッパーのみ導入（Sky3D 24h / SunshineClouds2 雲海 / clayjohn 天候）
python3 patches/apply_patches.py --apply --only debug

# ez-tree の 1K PBR テクスチャ 40 枚を修復（git-lfs 未導入でも HTTPS 経由で自動取得）
python3 patches/apply_patches.py --apply --only eztree_lfs

# Godot 4.4〜4.7 向け GodotOceanWaves Push Constant 16B アライメントパッチを適用
python3 patches/apply_patches.py --apply --only ocean47

# すべてのパッチとラッパーを元のクリーンな状態へ復元
python3 patches/apply_patches.py --revert
```

Intel 内蔵 GPU（MoltenVK）での注意点や Godot 4.7 エラー詳細、WebGPU フラグについては [TROUBLESHOOTING.md](TROUBLESHOOTING.md) をご覧ください。

---

## おすすめの組み合わせ

- **Godot 4 スタイライズド・オープンワールド**：`01 (SunshineClouds2 / clayjohn)` + `02 (Sky3D)` + `03 (GodotGrass)` + `05 (GodotOceanWaves または boujie_water_shader)` + `06 (gdquest/godot-shaders)`
- **ブラウザ 3D / Three.js / WebGPU 表現**：`04 (ez-tree の GLB 書き出し)` + `06 (tidewater / three-good-godrays)` + `07 (summer-cycle / threejs-stylized-paint-shader)`

---

## ライセンスと権利表記

- 本リポジトリの起動スクリプト・互換パッチ・デバッグ用 GDScript・ドキュメントは **MIT License**（[LICENSE](LICENSE)）で提供されます。
- `demos/` 配下の 11 リポジトリは Git Submodule により原作者公式リポジトリへ直接紐づけられており、それぞれの原ライセンスが適用されます。
- **商用利用時の重要注意**：`gdquest-demos/godot-shaders` のソースコードおよびシェーダーは **MIT** ですが、同梱の 3D モデル・テクスチャ素材は **CC-BY-NC-SA 4.0（非商用）** です。商用タイトルへ組み込む際はシェーダーロジックのみ利用し、モデル・テクスチャは独自素材に差し替えてください。詳細は [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) を参照してください。
