<div align="center">

<img src="docs/screenshots/anime-timer-icon.png" width="112" alt="애니메 타이머 아이콘">

# 애니메 타이머 (Anime Timer)

애니메이션 동작에 걸리는 시간을 초와 프레임으로 재는 무료 오프라인 Windows 스톱워치

[![다운로드 — shrimpdev.win](https://img.shields.io/badge/%EB%8B%A4%EC%9A%B4%EB%A1%9C%EB%93%9C-shrimpdev.win-FF7A59)](https://shrimpdev.win/ko/programs/anime-timer/)
[![Checks](https://github.com/shrimpdev-win/anime-timer/actions/workflows/check.yml/badge.svg)](https://github.com/shrimpdev-win/anime-timer/actions/workflows/check.yml)
[![License: GPL-3.0-only](https://img.shields.io/badge/license-GPL--3.0--only-blue)](LICENSE)
[![Version](https://img.shields.io/badge/version-0.1.0-informational)](https://shrimpdev.win/ko/programs/anime-timer/)
![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)
![Stack](https://img.shields.io/badge/stack-Tauri%202%20%C2%B7%20Rust-24C8DB)
![Languages](https://img.shields.io/badge/UI-%ED%95%9C%EA%B5%AD%EC%96%B4%20%C2%B7%20English%20%C2%B7%20%E6%97%A5%E6%9C%AC%E8%AA%9E%20%C2%B7%20%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-lightgrey)

**[공식 사이트 및 Windows 다운로드 (shrimpdev.win)](https://shrimpdev.win/ko/programs/anime-timer/)**

[English](README.md) | **한국어**

</div>

<p align="center">
  <img src="docs/screenshots/anime-timer-laps.png" alt="24fps 기준으로 초와 프레임, 구간 기록을 측정하는 애니메 타이머 화면">
</p>

## 다운로드 및 설치

Windows 10·11용 공식 설치 파일은 개발새우 사이트에서 내려받을 수 있습니다.

- 한국어: https://shrimpdev.win/ko/programs/anime-timer/
- English: https://shrimpdev.win/en/programs/anime-timer/
- 日本語: https://shrimpdev.win/ja/programs/anime-timer/
- 简体中文: https://shrimpdev.win/zh/programs/anime-timer/

현재 사용자 계정에 바로 설치됩니다(관리자 권한 불필요). 실행 후 왼쪽 위 fps 버튼에서 작업 프레임 수(기본 24fps)를 고르고 바로 측정할 수 있습니다.

| FPS 실시간 전환 | 설정 및 전역 단축키 |
|---|---|
| ![30fps로 전환해 프레임 수를 다시 계산한 화면](docs/screenshots/anime-timer-frames.png) | ![FPS, 단축키, 다른 앱 사용 중 동작, 언어 설정 화면](docs/screenshots/anime-timer-settings.png) |

## 주요 기능

- **초 + 프레임 동시 표시:** `초 + 프레임`(예: 24fps 기준 `1 + 3`), 전체 프레임 수(`27F`), 일반 시계 형식을 한 화면에서 확인합니다.
- **자유로운 FPS 설정 (1–240):** 12·24·30·60 프리셋 또는 1~240 정수를 직접 입력할 수 있으며, FPS를 바꾸면 이미 잰 시간과 구간 기록도 즉시 재계산됩니다.
- **구간(랩) 기록 및 복사:** 동작이나 대사가 바뀌는 순간마다 구간을 남기고, 위쪽 복사 버튼으로 메모나 타임시트 표에 바로 붙여넣을 수 있습니다.
- **항상 위에 두는 작은 창:** 핀 버튼으로 그림·애니메이션 작업 창 위에 고정하고 원하는 크기로 조절합니다.
- **전역 단축키 지원:** 시작/일시정지, 구간 기록, 초기화 키를 바꿀 수 있으며 다른 앱을 쓰는 중에도 동작하도록 켤 수 있습니다.
- **완전 오프라인 · 4개 언어:** 인터넷 연결이나 계정 없이 동작하며 한국어·English·日本語·简体中文을 지원합니다.

## 소스에서 직접 빌드하기

필수 도구: Windows 10/11, [Node.js](https://nodejs.org/) 20+, [Rust](https://rustup.rs/) (stable), WebView2 Runtime.

```powershell
npm ci
cargo check --manifest-path src-tauri/Cargo.toml
npm run dev
```

로컬 릴리스 빌드:

```powershell
npm run build
```

## 라이선스

Copyright © 2026 shrimpdev.

GNU General Public License v3.0 only ([LICENSE](LICENSE))에 따라 공개됩니다.
