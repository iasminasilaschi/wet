<!-- Auto-generated guidance for AI coding agents working on this repo -->
# Copilot instructions — wet (Flutter multi-platform app)

Purpose
- Help AI agents become productive quickly in this Flutter project by calling out the app structure, developer workflows, and project-specific conventions.

Big picture
- This is a small Flutter app whose entrypoint is `lib/main.dart` and which targets Android, iOS, Linux, macOS, Windows, and Web.
- UI and app logic belong under `lib/` (Dart). Native platform glue lives in `android/`, `ios/`, `linux/`, `macos/`, `windows/` directories.
- Plugin registration is generated for each platform — avoid editing generated files under `*/flutter/generated_plugin_registrant.*` and `ios/Runner/GeneratedPluginRegistrant.*`.

Where to start
- Open `lib/main.dart` to see the app entrypoint and basic widget tree.
- Inspect `pubspec.yaml` for dependencies and SDK constraints (currently Dart SDK ^3.10.3 and `flutter_lints`).
- Check `README.md` (root) for any human-authored onboarding notes (minimal in this project).

Build, run, and test (common commands)
- Install deps: `flutter pub get`
- Run on connected device/emulator: `flutter run -d <device-id>` (examples: `android`, `ios`, `linux`, `windows`, `macos`, `web-server`).
- Build artifacts: `flutter build apk|ios|linux|macos|windows|web` depending on target.
- Run unit/widget tests: `flutter test` (no tests currently present).
- Android-specific Gradle (Kotlin DSL): use `./gradlew assembleDebug` in `android/` or `flutter build apk` from project root.
- iOS: `flutter build ios` or open `ios/Runner.xcworkspace` in Xcode for simulator/device builds.

Platform & integration notes
- Android: Kotlin-DSL Gradle scripts are used (`android/build.gradle.kts`, `android/app/build.gradle.kts`).
- iOS/macOS: native runner and storyboards/resources are under `ios/Runner/` and `macos/Runner/`.
- Linux/Windows: native runner code is present under `linux/runner/` and `windows/runner/` — platform-specific C/C++ glue uses CMake.
- Generated plugin registrant files are present for each platform (do not modify).

Project-specific conventions
- Keep Dart/Flutter app code in `lib/`. Prefer adding new features as separate files under `lib/` rather than mutating `main.dart` where possible.
- Use `pubspec.yaml` to add packages; after modifying it always run `flutter pub get`.
- Follow `flutter_lints` defaults — this repo already includes `analysis_options.yaml` at root which the linter uses.

How AI agents should propose changes
- Create minimal, focused diffs. Prefer editing files under `lib/` and CI/build config only when necessary.
- Do not edit generated platform files (named `generated_plugin_registrant.*` or files in `*/ephemeral/`).
- If a platform change is required, note the exact file(s) to modify in the patch and include a brief rationale.
- For dependency changes: update `pubspec.yaml`, run `flutter pub get`, and include a short note about why the package is required.

Examples (typical tasks)
- Add a new screen: create `lib/screens/new_screen.dart`, add route or navigator invocation in `lib/main.dart`.
- Add a package: update `pubspec.yaml`, run `flutter pub get`, import where needed in `lib/` and reference in the patch.
- Fix lint: run `dart analyze` or `flutter analyze` locally; prefer small edits that match `flutter_lints` patterns.

Key files to inspect
- `lib/main.dart` — app entrypoint and example widget.
- `pubspec.yaml` — dependencies and Flutter config.
- `android/`, `ios/`, `linux/`, `macos/`, `windows/` — platform runners and native glue.
- `analysis_options.yaml` — linting rules to adhere to.

Questions for a human reviewer (if any ambiguity)
- Should new features use a specific state-management approach (Provider, Bloc, Riverpod)? (not specified in repo)
- Is there a preferred CI workflow or release pipeline to follow when altering native build files?

If you need more context, ask the maintainer for preferred state-management, CI details, or platform-specific constraints.

-- End of guidance
