# Feature Spec: Onboarding First Page

## Status

- Owner: Project owner
- Created: 2026-05-06
- Updated: 2026-05-06
- Status: Implemented

## Goal

Show a polished onboarding flow to first-time users before they sign in or use the app. This implementation covers the first of three onboarding pages.

## Scope

In scope:

- Replace the existing onboarding login/sign-up/guest page with a three-page onboarding flow.
- Implement the first page from the Pencil screenshot.
- Add page indicator logic for three pages.
- Add Continue and Skip behavior.
- Preserve first-time startup routing through `firstTimeKey`.

Out of scope:

- Final designs for onboarding pages 2 and 3.
- Authentication redesign.
- Guest-mode redesign.

## Users And Jobs

- As a first-time user, I want to understand the app value quickly before entering the app.
- As a returning user, I should not see onboarding after it has been skipped or completed.

## Entry Points

- Route: `/onboarding`
- Source screen or action: app startup when `SharedPreferences[firstTimeKey]` is `true` or missing.
- Required arguments: none.

## User Flow

1. First-time user opens the app.
2. App routes to `/onboarding`.
3. User sees onboarding page 1.
4. User taps Continue to advance to page 2.
5. User can swipe between onboarding pages.
6. User taps Skip to mark onboarding as seen and navigate to sign in.
7. User reaches page 3 and taps the final action to mark onboarding as seen and navigate to sign in.

## UI Requirements

- Layout: portrait mobile onboarding screen with top hero image, title, description, bottom dots, Continue button, and Skip text action.
- Page 1 title: `Fresh Coffee In 10 Minutes`.
- Page 1 description: `Discover warm brews, seasonal beans, and pastries from nearby artisan coffee shops.`
- Primary action: green full-width button labeled `CONTINUE`.
- Secondary action: centered `SKIP` text button.
- Indicator: 3 dots, first dot active on page 1.
- Image: square latte photo with rounded corners, matching the Pencil screenshot direction.
- Responsive behavior: content should fit on common mobile heights without clipping; on short devices, the central content may scroll.
- Accessibility: buttons need semantic labels through visible text.

## Pencil Design Reference

- Screenshot pasted in conversation: first onboarding page.
- Pencil page/frame name: not provided.
- Target device size: screenshot is approximately 393 x 852 logical layout.
- Notes: screenshot shows iOS status bar; Flutter implementation relies on device/system status bar rather than drawing a fake status bar.

## States

- Loading: not applicable.
- Empty: not applicable.
- Success: first onboarding page visible.
- Error: image asset missing should display the standard image error icon.
- Disabled: Continue is always enabled.
- Offline or stale data: not applicable; page is static.

## Data Requirements

- Entities/models: none.
- API endpoints or repositories: none.
- Local storage: `firstTimeKey` is set to `false` when user skips or finishes onboarding.
- Events/use cases: none.
- Analytics/logging: none.

## Navigation

- Continue on page 1 advances to page 2.
- Continue on page 2 advances to page 3.
- Final action on page 3 navigates to `/sign_in`.
- Skip from any onboarding page navigates to `/sign_in`.
- Both Skip and final completion remove onboarding from the navigation stack.

## Acceptance Criteria

- [x] First-time app launch still routes to onboarding.
- [x] Onboarding is represented as a three-page flow.
- [x] Page 1 matches the supplied screenshot hierarchy, copy, image style, dots, Continue button, and Skip action.
- [x] Continue advances the `PageView`.
- [x] Skip stores `firstTimeKey = false` and navigates to sign in.
- [x] Page indicator updates when swiping or tapping Continue.

## Implementation Notes

- Likely files:
  - `lib/features/onboarding/presentation/pages/onboarding.dart`
  - `assets/images/onboarding/fresh-coffee.png`
- Dependency injection changes: none.
- Code generation needed: no.
- Test targets: widget test can be added later for Continue/Skip behavior.

## Open Questions

- Designs and final copy for onboarding pages 2 and 3 are pending.
- Confirm whether Skip should navigate to sign in or continue as guest. Current implementation navigates to sign in because onboarding and guest entry are separate product decisions.

