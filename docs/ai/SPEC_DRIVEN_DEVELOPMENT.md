# Spec-Driven Development

Use this process for every non-trivial app change.

## Source Of Truth

- Product and behavior requirements live in `docs/specs/<feature-or-screen>.md`.
- Design screenshot handoffs live in `docs/design/PENCIL_HANDOFF.md` or in a linked spec.
- Implementation notes should stay close to the feature spec until the behavior is stable.

## Lifecycle

1. **Capture**
   - Create or update a spec from `docs/specs/TEMPLATE.md`.
   - Record the screen, user goal, entry points, states, data needs, and acceptance criteria.
   - Add the Pencil screenshot reference or paste summary when applicable.

2. **Clarify**
   - Identify ambiguous behavior, missing empty/error/loading states, missing copy, and missing assets.
   - Make conservative assumptions only when they match existing app behavior.

3. **Plan**
   - Map the change to the existing feature structure.
   - List touched files before editing.
   - Decide whether code generation, routing, dependency injection, or API contract changes are needed.

4. **Implement**
   - Build the smallest complete vertical slice.
   - Reuse shared widgets and feature patterns.
   - Keep generated files and handwritten files separate.

5. **Verify**
   - Run `dart analyze`.
   - Run `flutter test` when tests exist or when logic changed.
   - Run `dart run build_runner build --delete-conflicting-outputs` after changes to Freezed, JSON, or Retrofit sources.
   - Manually verify primary UI states on at least one mobile viewport.

6. **Close**
   - Update the spec with final decisions if the implementation differed from assumptions.
   - Note skipped verification or known follow-up work.

## Definition Of Ready

A spec is ready for implementation when it includes:

- Target screen or feature.
- User story or outcome.
- Entry and exit/navigation behavior.
- Data sources and fallback behavior.
- Loading, empty, error, and success states.
- Acceptance criteria.
- Design reference, screenshot, or explicit statement that existing style should be reused.

## Definition Of Done

A change is done when:

- Acceptance criteria are met.
- The implementation follows the existing feature architecture.
- Routes and dependency injection are wired when needed.
- Generated files are updated when needed.
- Static analysis and relevant tests have been run or explicitly reported as not run.
- The spec reflects important final behavior.

