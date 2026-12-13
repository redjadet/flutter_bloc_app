# Weekly upgrade validate — analyzer infos

Clear 27 analyzer infos that fail the scheduled `weekly_upgrade_validate_all`
lane after `flutter upgrade` and `pub upgrade --major-versions` (Drift).

## Why

`flutter analyze` treats deprecated `Future.value` sync factories, legacy FCM
token APIs, and FirebaseUI `material.dart` imports as infos; `./bin/checklist`
fails on any info in that drift job.

## How

- Use `Future.syncValue` in shared-preferences repos and sync-diagnostics ports.
- Isolate deprecated Firebase `material` / FCM token usage in
  analyzer-excluded bridge files (`firebase_ui_sdk_material.dart`,
  `firebase_messaging_legacy_tokens.dart`, test mock helper).
- Centralize Mocktail FCM stubs in `firebase_messaging_legacy_mock.dart` and
  tighten related unit tests.

## Verification

```bash
bash tool/check_feature_brief_linked.sh --base origin/main
./tool/analyze.sh
flutter analyze   # from apps/mobile
```

## Non-goals

No toolchain pin bump, `pubspec.lock` refresh for pins, or CI workflow edits
in this PR.