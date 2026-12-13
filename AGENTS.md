# AGENTS.md — working on Archisign

Instructions for AI coding agents and human contributors. Keep this file short and current.

## What this repository is

Archisign is an iOS-first spatial intelligence platform: LiDAR scanning, professional measurement,
editable floor plans, CAD/BIM export, construction estimating and site documentation.
This repo began as a fork of `wesbos/3d-model-anything` (MIT code; restricted demo assets).

| Path | Contents |
|---|---|
| `apps/house-capture/` | iOS/iPadOS app (SwiftUI, xcodegen `project.yml`, target **Archisign**). Capture engine at top level of `HouseCapture/`; Archisign features in `HouseCapture/Archisign/` |
| `apps/room-viewer/`, `packages/room-runtime/` | Three.js viewer (reusable runtime); `packages/room-physics`, `play/`, `knolling*` and `demos/office-*` are upstream demo code, not product |
| `.agents/skills/scan-to-threejs/` | Upstream agent skill + Python/JS helpers (reference, not production pipeline) |
| `docs/research/` | M0 research (sources + verification dates) |
| `docs/product/`, `docs/architecture/`, `docs/design/`, `docs/testing/`, `docs/development/` | Requirements, architecture, design system, validation plan, roadmap, task tracker, decision log |

Start with `docs/development/roadmap.md`, `docs/product/mvp-scope.md` and `docs/development/decision-log.md`.

## Hard rules

1. **Measurements are deterministic.** Never let AI/ML produce a measurement value. ML may classify or propose
   geometry (labelled `ai_suggested`); values come from the measurement core
   (`docs/architecture/measurement-engine.md`). SI units internally; convert only for display/export.
2. **Never claim what is not validated.** No accuracy, standards (ANSI Z765, IPMS), CAD-compatibility,
   security-certification or production-readiness claims without recorded validation evidence. Distinguish
   simulator testing from physical-device testing in every report.
3. **Evidence is immutable.** Finished capture sessions (`house-capture/5` bundles) are never rewritten.
   Engineering-model changes are operations with provenance.
4. **No fake integrations or formats.** Never rename a file to impersonate a native format (`.dwg`, `.rvt`,
   `.kit`, `.skp`…). Never ship UI for an integration that does not work end-to-end.
5. **Licensing.** Check `docs/research/legal-and-licensing.md` before adding a dependency. No GPL/AGPL code in
   the iOS app; copyleft or non-commercial code on servers needs a decision-log entry. Keep the upstream MIT
   notice in `LICENSE`. Never ship anything from `data/` or `docs/images/thumb-1.png` (see `ASSETS-LICENSE.md`).
6. **Secrets and privacy.** Never commit credentials, tokens, personal paths or real customer scans. Scans of
   homes are sensitive personal data. `tools/audit-public.py` must pass.
7. **No spending.** Do not create paid accounts, buy licences or enable paid services without founder approval.
8. **Git.** Branch from `main`; small reviewable commits; PRs target `harborfalcon/3d-model-anything` only,
   never upstream. Do not push to `main` directly. Note: `.github/workflows/pages.yml` deploys the upstream
   demo on pushes to `main` (pending founder decision to disable).
9. **Don't hide failures.** Never suppress failing tests or errors; record known limitations and tech debt in
   `docs/development/task-tracker.md`.

## Build and test

```sh
# Web viewer
npm ci && npm run build            # TypeScript + Vite
python3 tools/audit-public.py      # public-boundary check (CI)
python3 .agents/skills/scan-to-threejs/scripts/test_house_import.py

# iOS (needs Xcode 27 + xcodegen)
cd apps/house-capture && xcodegen generate
xcodebuild -project Archisign.xcodeproj -scheme Archisign -destination 'platform=iOS Simulator,name=iPhone 18 Pro' build
# Self-tests (Debug, simulator): launch with -selftest; capture requires a physical LiDAR device.
```

`apps/house-capture/build/` is generated output; do not commit it.

## Conventions

* Swift: SwiftUI, Swift Concurrency for new code; keep capture-engine behaviour unchanged unless a change is
  justified and device-tested. Coordinates: meters, +Y up, right-handed.
* Docs: every external fact carries a source URL and verification date. Classify requirements as one of:
  Verified and feasible · Requires commercial licensing · Requires partner approval · Requires physical-device
  testing · Requires professional human assistance · Experimental · Not currently feasible.
* Record architectural decisions in `docs/development/decision-log.md`.
