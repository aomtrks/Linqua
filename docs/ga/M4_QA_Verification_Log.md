# M4 Quality Assurance, Change Request & Regression Verification Log
**Prepared by:** Nihat Avcı (230719001 - UI/UX & Documentation/QA Lead) & Oğuzhan Şükrü Keleş (230717016 - QA Lead)
**Date:** December 13, 2026
**Milestone:** M4 — Project Control and Adaptation (Sprint 3)

## 1. Change Request & M4 Feature Integration Summary
During Sprint 3 (M4), Team 1 completed the two baselined secondary mini-games (#19, #20) and processed three approved Change Requests (#23, #24, #25) alongside full Drawer & Daily Streak integration (#21):
- **Issue #19 (Sliding Puzzle):** `lib/sliding_puzzle_game.dart` — 8x10 grid, horizontal drag collision limits, async gravity cascade, bomb booster, JSON state persistence.
- **Issue #20 (Log Sorting):** `lib/log_sorting_game.dart` — 60 FPS `LogPainter` canvas, neighbor slice merge cascade, 65% helpful-spawn Pity System, and 4 coin boosters.
- **CR-01 / Issue #23 (Phrasal Verb Fusion Reactor):** `lib/phrasal_verbs_data.dart` + `lib/fusion_reactor_game.dart` — 1,000+ 2-word and 3-word phrasal verbs, orbiting draggable balloons, reactor shockwave painter, local score persistence, and Hive pool saving.
- **CR-02 / Issues #24 & #25 (A1–C1 Grammar Library):** `lib/grammar_data.dart` + `lib/grammar_screen.dart` — Structured A1–C1 grammar reference hierarchy, search/filter UI, native `FlutterTts` example playback, and one-tap vocabulary pool integration.
- **Issue #21 (Daily Streak & Drawer Integration):** `lib/main_screen.dart` — Daily visit streak tracker via `SharedPreferences`, full Drawer routing to all 5 learning/game modules, and background ML Kit download fallback (`isWifiRequired: false`).

## 2. Static Analysis & Unit Test Gate
- **`flutter analyze` Output:** `No issues found! (0 errors, 0 warnings)`
- **`flutter test` Output:** `All tests passed! (100% pass rate in test/word_model_test.dart)`

## 3. M4 End-to-End Regression Test Matrix
| Test ID | Feature / Module | Mode | Target Criterion | Measured Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Android Share Intent Capture & Dual-Engine Translation | Online | < 2.0s capture & < 1.5s POS lookup | 1.12s average | **PASS** |
| **TC-02** | Physical Device First-Launch ML Kit Model Download | Mobile Data / Wi-Fi | No Wi-Fi lock; background fallback works | Downloads cleanly via `isWifiRequired: false` | **PASS** |
| **TC-03** | Airplane Mode Offline Translation & Hive Persistence | Offline | 100% offline availability | 0.24s ML Kit local response | **PASS** |
| **TC-04** | SM-2 Flashcards (`GameScreen`) & Cryptogram (`#16`, `#17`) | Offline | 60 FPS & accurate SM-2 scheduling | Verified; no regressions | **PASS** |
| **TC-05** | Sliding Puzzle (`#19`) Gravity & Bomb Booster | Offline | 60 FPS & `SharedPreferences` restore | State & high score persist | **PASS** |
| **TC-06** | Log Sorting (`#20`) Pity System & 4 Boosters | Offline | Smooth `CustomPainter` & deadlock prevention | Cascade & boosters verified | **PASS** |
| **TC-07** | Phrasal Verb Fusion Reactor (`#23`) | Offline | 2/3-part fusion, +5 score, Hive pool save | All 5 stages & pool save work | **PASS** |
| **TC-08** | A1–C1 Grammar Library (`#24`, `#25`) & Daily Streak (`#21`) | Offline | Search/TTS playback & streak persistence | Light/Dark UI & TTS verified | **PASS** |
