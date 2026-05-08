# AI Agent Instructions

This repository is a Flutter coffee ordering app. Treat this file as the default operating guide for AI coding agents working in this project.

## Project Shape

- Flutter SDK constraint: `>=3.3.3 <4.0.0`.
- State management: `flutter_bloc`, `bloc`, and `hydrated_bloc`.
- Dependency injection: `get_it` through `lib/injection_container.dart`.
- Networking: `dio` and `retrofit`.
- Models/entities: `freezed`, `json_serializable`, and generated `*.freezed.dart` / `*.g.dart` files.
- Local persistence: `HydratedBloc`, `SharedPreferences`, and `flutter_secure_storage`.
- Main user domains: auth, onboarding, home, banners, categories, products, shops, cart, cards, orders, search, user profile.

## Architecture Rules

- Follow the existing feature-first layout:
  - `lib/features/<feature>/domain/entities`
  - `lib/features/<feature>/domain/repository`
  - `lib/features/<feature>/domain/usecases`
  - `lib/features/<feature>/data/datasource`
  - `lib/features/<feature>/data/models`
  - `lib/features/<feature>/data/repository`
  - `lib/features/<feature>/presentation/bloc`
  - `lib/features/<feature>/presentation/pages`
  - `lib/features/<feature>/presentation/widgets`
- Keep business decisions in use cases, repositories, and BLoCs. Keep widgets focused on layout and UI state rendering.
- Register new API services, repositories, use cases, and BLoCs in `lib/injection_container.dart`.
- Add route constants in `lib/core/constants/routes.dart` and route handling in `lib/config/routes/app_routes.dart`.
- Do not edit generated files directly. Change the source file and run code generation.
- Preserve existing user changes in the working tree. Do not revert unrelated files.

## Implementation Workflow

1. Read the relevant spec in `docs/specs/` before coding.
2. Inspect the current feature code and shared widgets before creating new patterns.
3. Implement the smallest complete vertical slice that satisfies the spec.
4. Run formatting, static analysis, and targeted tests where available.
5. Update the spec if implementation reveals an important product or technical decision.

## Commands

- Get packages: `flutter pub get`
- Generate code: `dart run build_runner build --delete-conflicting-outputs`
- Analyze: `dart analyze`
- Test: `flutter test`
- Run with API base URL: `flutter run --dart-define=baseUrl=<api-base-url>`

## Design Workflow

The owner uses Pencil to generate UI designs and will paste page screenshots into the conversation. Use:

- `docs/design/PENCIL_HANDOFF.md` to capture each screenshot handoff.
- `docs/design/DESIGN_SYSTEM.md` for reusable visual decisions and Flutter translation rules.
- The existing Flutter Material widget style unless a spec or screenshot clearly changes it.

When implementing from a screenshot, infer layout carefully but call out any ambiguous behavior, missing states, or missing assets in the spec before coding.

