# 스타일라이즈드 3D 환경 셰이더 7레이어 오픈소스 디버그 키트

<p align="center">
  <a href="README.md">English</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <strong>한국어</strong>
</p>

> **Godot 4 + Three.js + WebGPU** 기반 스타일라이즈드 3D 환경 셰이더 **7개 레이어 · 11개 실구동 검증 오픈소스 프로젝트(총 13,983★ · 소스 코드 전원 MIT / zlib 상업적 이용 가능)** 를 한곳에서 실행하고 디버깅할 수 있는 경량 워크벤치입니다.
>
> 실기 데모 영상 및 정리: [@BeyondTheBoxCN](https://x.com/BeyondTheBoxCN) · 모든 업스트림 프로젝트는 Git Submodule로 검증된 커밋에 직접 연결되며, 원저작자의 소스를 재패키징하거나 라이선스를 변경하지 않습니다.

![7-Layer Stylized 3D Environment Shaders Preview](docs/cover_preview.jpg)

---

## 이 키트가 해결하는 문제

볼류메트릭 구름, 24시간 낮/밤 하늘, 바람에 흔들리는 풀, 절차적 나무 생성, FFT 실시간 바다 파도, 볼류메트릭 갓레이, 유화/과슈 브러시 셰이더는 각기 다른 저장소에 흩어져 있어 직접 클론하면 **Git LFS 텍스처 누락, Godot 4.7 Push Constant 오류, 내장 GPU(MoltenVK) 컴파일 실패, 예제 씬의 디버그 흰 큐브 잔존** 같은 환경 이슈를 자주 만나게 됩니다.

본 저장소는 자체 용량 **`1 MB 미만`** 의 가벼운 구조로 11개 프로젝트를 바로 실행할 수 있게 정리했습니다.

- **필요한 레이어만 얕은 클론(`--depth 1`)**: `.gitmodules`로 검증된 커밋을 고정해 전체 11개를 한 번에 받거나 원하는 1개 레이어만 선택해 받을 수 있습니다.
- **`ez-tree` Git LFS 텍스처 자동 복구**: `04_ez_tree` 내부의 130바이트 LFS 포인터를 자동 감지하여 `git lfs pull` 또는 HTTPS 직접 다운로드로 1K PBR 나무껍질·나뭇잎 텍스처 40장을 복구합니다(`git-lfs` 미설치 환경에서도 동작).
- **원복 가능한 호환 패치 및 디버그 씬**: Godot 4.4~4.7에서 `GodotOceanWaves`를 테스트하기 위한 16바이트 Push Constant 정렬 패치(`patches/apply_patches.py --apply --only ocean47`)와 `Sky3D`(정적 타입 24시간 타임랩스), `SunshineClouds2`(디버그 큐브 숨김 + 구름 협곡 카메라), `clayjohn`(자동 날씨 전환) 비파괴 래퍼 씬을 제공합니다.
- **크로스 플랫폼 원클릭 런처**: macOS / Linux(`bash`) 및 Windows(`PowerShell`) 대화형 메뉴(`1~11`)를 통해 웹 데모나 Godot 에디터(`--editor` / `-Editor`)를 바로 실행할 수 있습니다.

---

## 7레이어 아키텍처 및 데모 목록

| ID | 레이어 | 업스트림 저장소 (원저작자 저장소에 Star를 눌러주세요!) | Stars (2026-12-06) | 확인된 라이선스 | 엔진 / GPU 권장 사양 | 영상 / 라이브 데모 |
|---:|---|---|---:|---|---|---|
| **1** | 01 볼류메트릭 구름 | [Bonkahe/SunshineClouds2](https://github.com/Bonkahe/SunshineClouds2) | 646 | MIT | Godot 4.4+ Forward+ (외장 GPU 권장) | 메인 0:03 · Reply 1/7 |
| **2** | 01 볼류메트릭 구름 | [clayjohn/godot-volumetric-cloud-demo](https://github.com/clayjohn/godot-volumetric-cloud-demo) | 366 | MIT | Godot 4 Forward+ (외장 GPU 권장) | Reply 1/7 |
| **3** | 02 24시간 낮/밤 하늘 | [TokisanGames/Sky3D](https://github.com/TokisanGames/Sky3D) | 976 | MIT | Godot 4.3+ (전 렌더러 호환) | 메인 0:07 · Reply 2/7 |
| **4** | 03 바람 풀밭 | [2Retr0/GodotGrass](https://github.com/2Retr0/GodotGrass) | 712 | MIT | Godot 4 Forward+ (GPU MultiMesh) | 메인 0:10 · Reply 3/7 |
| **5** | 04 절차적 3D 나무 | [dgreenheck/ez-tree](https://github.com/dgreenheck/ez-tree) | 1,813 | MIT | Three.js WebGL (내장 GPU 가능) | 메인 0:14 · Reply 4/7 |
| **6** | 05 FFT 실시간 파도 | [2Retr0/GodotOceanWaves](https://github.com/2Retr0/GodotOceanWaves) | 3,372 | MIT | **Godot 4.3** Forward+ (외장 GPU 필수, 4.7은 패치 참고) | 메인 0:17 · Reply 5/7 |
| **7** | 06 WebGPU 열대 섬 | [dgreenheck/tidewater](https://github.com/dgreenheck/tidewater) | 1,526 | MIT | 순수 WebGPU + WGSL (프레임워크 없음) | 메인 0:21 · Reply 6/7 · [체험](https://dgreenheck.github.io/tidewater/) |
| **8** | 06 스타일라이즈드 모음 | [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | 4,259 | **코드 MIT** / 아트 CC-BY-NC-SA 4.0 | Godot 4 (내장 GPU 가능) | 메인 0:21 · Reply 6/7 |
| **9** | 06 볼류메트릭 갓레이 | [Ameobea/three-good-godrays](https://github.com/Ameobea/three-good-godrays) | 239 | zlib | Three.js WebGL (내장 GPU 가능) | Reply 6/7 · [체험](https://three-good-godrays.ameo.design) |
| **10** | 07 지브리풍 3D 월드 | [StarKnightt/summer-cycle](https://github.com/StarKnightt/summer-cycle) | 73 | MIT | Three.js (외부 에셋 0 · 외장 GPU + Chromium 권장) | 메인 0:24 · Reply 7/7 · [체험](https://starknightt.github.io/summer-cycle/) |
| **11** | 07 유화/과슈 셰이더 | [SeloSlav/threejs-stylized-paint-shader](https://github.com/SeloSlav/threejs-stylized-paint-shader) | 1 | MIT | Three.js 0.185 (외부 에셋 0 · 내장 GPU 가능) | 메인 0:24 · Reply 7/7 · [체험](https://seloslav.github.io/threejs-stylized-paint-shader/) |

> **선택 보완 저장소 (Submodule 미포함 · 참고용)**:
> - 캐릭터 상호작용 풀 눕힘 + 에디터 브러시 식재: [IcterusGames/SimpleGrassTextured](https://github.com/IcterusGames/SimpleGrassTextured) (`589★` · MIT)
> - 컴퓨트 셰이더 없는 경량 커스틱 무한 수면: [Chrisknyfe/boujie_water_shader](https://github.com/Chrisknyfe/boujie_water_shader) (`191★` · MIT)

---

## 빠른 시작 (Quickstart)

### 사전 요구 사항
- **Git**(필수), **Python 3.9+**(패치 스크립트 및 `three-good-godrays` 정적 서버용)
- Godot 데모: **Godot 4.3+** (`GodotOceanWaves` 실구동 기준은 **Godot 4.3**, Godot 4.4~4.7에서는 아래 패치 적용)
- 웹 데모: **Node.js 18+** (`#10`, `#11`은 `pnpm` / `corepack` 권장)

### macOS / Linux

```bash
# 1. 경량 워크벤치 클론 (1 MB 미만)
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 2. 필요한 데모만 얕은 클론으로 받기
./scripts/setup.sh 3 5 11      # 내장 GPU에서도 가볍게 도는 입문 조합
./scripts/setup.sh web         # Three.js / WebGPU 웹 데모 5종 + 패키지 설치
./scripts/setup.sh godot       # Godot 4 데모 6종 + 디버그 씬 설치
./scripts/setup.sh all         # 전체 11종 + ez-tree LFS 텍스처 자동 복구

# 3. 대화형 메뉴 또는 번호 지정 실행
./scripts/launch.sh
./scripts/launch.sh 5          # ez-tree 로컬 서버 바로 실행
./scripts/launch.sh 3 --editor # Sky3D를 Godot 에디터로 열기
```

### Windows (PowerShell)

```powershell
git clone https://github.com/dominonotesexpert/stylized-3d-env-shaders-kit.git
cd stylized-3d-env-shaders-kit

# 원하는 대상 설치 (all | godot | web | 1..11)
.\scripts\setup.ps1 3 5 11

# 실행 메뉴 또는 직접 실행
.\scripts\launch.ps1
.\scripts\launch.ps1 5
.\scripts\launch.ps1 3 -Editor
```

> Godot 실행 파일이 `PATH`에 없다면 `GODOT_BIN`으로 경로를 지정할 수 있습니다.
> - macOS / Linux: `GODOT_BIN=/path/to/godot ./scripts/launch.sh 3`
> - Windows: `$env:GODOT_BIN = "C:\Tools\Godot_v4.3.exe"; .\scripts\launch.ps1 6`

---

## 패치 및 디버그 씬 관리

```bash
# 현재 패치 및 디버그 씬 상태 확인
python3 patches/apply_patches.py --status

# 비파괴 디버그 씬만 설치 (Sky3D 24h / SunshineClouds2 구름 카메라 / clayjohn 날씨)
python3 patches/apply_patches.py --apply --only debug

# ez-tree 1K PBR 텍스처 40장 자동 복구 (git-lfs 없어도 HTTPS로 다운로드)
python3 patches/apply_patches.py --apply --only eztree_lfs

# Godot 4.4~4.7용 GodotOceanWaves Push Constant 16바이트 정렬 패치 적용
python3 patches/apply_patches.py --apply --only ocean47

# 모든 패치와 래퍼 씬 원상 복구
python3 patches/apply_patches.py --revert
```

Intel 내장 GPU(MoltenVK) 이슈, Godot 4.7 Push Constant 원인, WebGPU 및 외장 GPU 요구 사항은 [TROUBLESHOOTING.md](TROUBLESHOOTING.md)에서 확인할 수 있습니다.

---

## 추천 조합 가이드

- **Godot 4 스타일라이즈드 오픈월드**: `01 (SunshineClouds2 / clayjohn)` + `02 (Sky3D)` + `03 (GodotGrass)` + `05 (GodotOceanWaves 또는 boujie_water_shader)` + `06 (gdquest/godot-shaders)`
- **브라우저 3D / Three.js / WebGPU 인터랙티브 씬**: `04 (ez-tree GLB 내보내기)` + `06 (tidewater / three-good-godrays)` + `07 (summer-cycle / threejs-stylized-paint-shader)`

---

## 라이선스 및 저작권 안내

- 본 저장소의 런처 스크립트, 호환 패치, 디버그 GDScript 및 문서는 **MIT License**([LICENSE](LICENSE))를 따릅니다.
- `demos/` 아래 11개 프로젝트는 Git Submodule로 공식 업스트림 저장소에 직접 연결되며, 각 원저작자의 라이선스가 그대로 적용됩니다.
- **상업적 이용 시 필독**: `gdquest-demos/godot-shaders`의 코드와 셰이더는 **MIT**이지만, 포함된 예제 3D 모델과 이미지 텍스처는 **CC-BY-NC-SA 4.0(비상업적)** 입니다. 상용 게임에 적용할 때는 셰이더 코드만 참고하고 모델/텍스처는 자체 에셋으로 교체해야 합니다. 상세 목록은 [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md)를 확인하세요.
