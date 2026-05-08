# Feature Spec: Onboarding Second Page

## Status

- Owner: Project owner
- Created: 2026-05-06
- Updated: 2026-05-06
- Status: Implemented

## Goal

Implement the second page in the three-page onboarding flow so users understand they can choose coffee beans by roast, flavor, and brewing preferences.

## Scope

In scope:

- Replace the temporary second onboarding placeholder with the Pencil screenshot design.
- Use a local beans image asset.
- Keep the shared onboarding footer, three-dot indicator, swipe behavior, and Skip behavior.
- Change the primary button label on page 2 to `NEXT`.

Out of scope:

- Final design for onboarding page 3.
- Product filtering implementation.
- Authentication or guest-mode changes.

## Users And Jobs

- As a first-time user, I want to see that the app supports personalized coffee choices before I enter the app.

## Entry Points

- Route: `/onboarding`
- Source screen or action: first-time app startup or swipe/Continue from onboarding page 1.
- Required arguments: none.

## User Flow

1. User reaches onboarding page 2 by swiping or tapping Continue on page 1.
2. User sees the coffee beans image, title, description, second dot active, `NEXT` button, and Skip action.
3. User taps `NEXT` to advance to page 3.
4. User taps `SKIP` to mark onboarding as seen and navigate to sign in.

## UI Requirements

- Layout: same onboarding structure as page 1.
- Page 2 title: `Choose Beans You Love`.
- Page 2 description: `Single-origin, blends, or decaf. Filter by roast level, flavor notes, and brewing style.`
- Primary action: green full-width button labeled `NEXT`.
- Secondary action: centered `SKIP` text button.
- Indicator: 3 dots, second dot active on page 2.
- Image: square close-up photo of coffee beans in a glass jar with rounded corners.
- Responsive behavior: content should fit on common mobile heights without clipping; on short devices, the central content may scroll.

## Pencil Design Reference

- Screenshot pasted in conversation: second onboarding page.
- Pencil page/frame name: not provided.
- Target device size: screenshot is approximately 393 x 852 logical layout.
- Notes: Flutter relies on system status bar instead of drawing a fake status bar.

## States

- Loading: not applicable.
- Empty: not applicable.
- Success: second onboarding page visible.
- Error: image asset missing should show a fallback coffee icon.
- Disabled: `NEXT` is always enabled.
- Offline or stale data: not applicable; page is static.

## Data Requirements

- Entities/models: none.
- API endpoints or repositories: none.
- Local storage: no write on `NEXT`; `firstTimeKey` is set to `false` only when skipped or completed.
- Events/use cases: none.
- Analytics/logging: none.

## Navigation

- `NEXT` on page 2 advances to page 3.
- `SKIP` navigates to `/sign_in`, removes onboarding from the stack, and marks onboarding as seen.

## Acceptance Criteria

- [x] Page 2 uses the supplied copy and hierarchy.
- [x] Page 2 uses a local image asset at `assets/images/onboarding/choose-beans.png`.
- [x] Second page indicator dot is active when page 2 is visible.
- [x] Primary button label is `NEXT` on page 2.
- [x] Tapping `NEXT` advances to page 3.
- [x] Tapping `SKIP` marks onboarding complete and navigates to sign in.

## Implementation Notes

- Files:
  - `lib/features/onboarding/presentation/pages/onboarding.dart`
  - `assets/images/onboarding/choose-beans.png`
  - `docs/design/PENCIL_HANDOFF.md`
- Dependency injection changes: none.
- Code generation needed: no.
- Test targets: widget test can be added later for page-specific button labels and page progression.

## Open Questions

- Final page 3 design and copy are pending.

