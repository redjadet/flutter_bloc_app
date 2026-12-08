# Flutter 3.50.2 pre-upgrade analyzer infos

Clear analyzer infos that fail `./bin/checklist` on Mac mini Flutter **3.50.2** /
Dart **3.14.2** before the repo pin bump.

## Why

Mini SoT already runs 3.50.2. On main tip (pins still 3.47.9 / 3.13.7),
`flutter analyze` reported 18 infos that the delivery checklist treats as
failure: deprecated `package:flutter/material.dart` (prefer
`material_ui`), unused `package:flutter/rendering.dart` imports once
`material_ui`/`cupertino_ui` cover the symbols, and one
`avoid_types_on_closure_parameters` in native showcase telemetry.

## How

- Swap flagged `flutter/material.dart` imports to `material_ui` (lib + tests +
  one perf IT helper).
- Drop redundant `flutter/rendering.dart` imports in list/grid widgets.
- Drop explicit closure parameter type in
  `event_channel_native_showcase_telemetry_service.dart`.
- Keep FirebaseUI profile `AppBar` on SDK material via prefixed import +
  `deprecated_member_use` ignore (SDK `AppBar` type required by
  `ProfileScreen`).
- Refresh `pubspec.lock` / generated registrants from `flutter pub get` on the
  new SDK (no pin/docs/CI bump in this change).
- Swallow inbound `fontsChange` early in `test/flutter_test_config.dart` (same
  approach as the weekly-drift fontsChange fix) so
  `RelayoutWhenSystemFontsChangeMixin` cannot race dispose during memory-leak
  smoke / layout-overflow lanes; stop clearing the handler in web bootstrap
  smoke.
- Refresh `counter_page_loading` phone/tablet_portrait goldens for Flutter
  3.50.2 pixel drift (~0.37% / ~0.13%).

## Verification

- `./tool/analyze.sh` → No issues found
- `bash tool/run_memory_leak_tests.sh` (or checklist memory_leak step)
- `flutter test test/counter_page_golden_test.dart` (no `--update-goldens`)
- `./bin/checklist` (Lacie, TMPDIR on Lacie)
- All-platform IT after checklist green (iOS / macOS / Android / Web)

## Non-goals

- Does **not** update `docs/toolchain_versions.env`, FVM, CI pins, or README
  badges; that follows in the dedicated 3.50.2 pin PR after this gate is green.
