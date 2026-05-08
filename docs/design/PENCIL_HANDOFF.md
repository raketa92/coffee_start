# Pencil Screenshot Handoff

Use this file to convert pasted Pencil screenshots into implementable Flutter requirements.

## How To Paste A New Screen

When sending a screenshot, include:

- Screen name.
- Pencil page or frame name.
- Device size or target viewport.
- Whether the screenshot replaces an existing screen or adds a new screen.
- Expected route or entry point.
- Any interactions not visible in the screenshot.
- Any API data fields that should populate the UI.

## Handoff Template

### Screen: <Name>

- Date:
- Pencil page/frame:
- Target device:
- Existing Flutter screen:
- Route:
- Status: Draft

#### Screenshot Notes

- Primary content:
- Primary action:
- Secondary actions:
- Navigation:
- Visible data:
- Missing states:

#### Layout Breakdown

- App bar:
- Body sections:
- Bottom navigation or fixed actions:
- Scroll behavior:
- Responsive behavior:

#### Data Mapping

| UI Element | Source | Notes |
| --- | --- | --- |
|  |  |  |

#### Implementation Target

- Feature folder:
- Page/widget files:
- BLoC/use case changes:
- Route changes:
- Shared widgets to reuse:

#### Acceptance Criteria

- [ ] Screenshot hierarchy is represented in Flutter.
- [ ] Long dynamic values do not overflow.
- [ ] Loading, empty, error, and success states are handled.
- [ ] Navigation and actions match the requested behavior.
- [ ] `dart analyze` passes or issues are documented.

## AI Implementation Notes

When implementing from a screenshot:

- Do not assume static mock content unless the user says it is static.
- Prefer existing domain entities and BLoCs for real data.
- If a screenshot omits a state, add a practical state that matches the app's current style.
- If colors or dimensions are not exact, choose consistent app-level values and document them in `DESIGN_SYSTEM.md` when they become reusable.

### Screen: Onboarding Page 1

- Date: 2026-05-06
- Pencil page/frame: not provided
- Target device: mobile portrait, screenshot approximately 393 x 852
- Existing Flutter screen: `lib/features/onboarding/presentation/pages/onboarding.dart`
- Route: `/onboarding`
- Status: Implemented

#### Screenshot Notes

- Primary content: rounded square photo of latte art in a yellow cup.
- Primary action: green `CONTINUE` button.
- Secondary action: centered `SKIP` text action.
- Navigation: 3 onboarding dots above the primary action.
- Visible data: static title and body copy.
- Missing states: pages 2 and 3 designs are pending.

#### Data Mapping

| UI Element | Source | Notes |
| --- | --- | --- |
| Hero image | `assets/images/onboarding/fresh-coffee.png` | Generated project asset matching screenshot direction. |
| Title | Static copy | `Fresh Coffee In 10 Minutes` |
| Description | Static copy | `Discover warm brews, seasonal beans, and pastries from nearby artisan coffee shops.` |
| First-time flag | `SharedPreferences[firstTimeKey]` | Set to false when skipped or completed. |

### Screen: Onboarding Page 2

- Date: 2026-05-06
- Pencil page/frame: not provided
- Target device: mobile portrait, screenshot approximately 393 x 852
- Existing Flutter screen: `lib/features/onboarding/presentation/pages/onboarding.dart`
- Route: `/onboarding`
- Status: Implemented

#### Screenshot Notes

- Primary content: rounded square photo of coffee beans in a dark glass jar.
- Primary action: green `NEXT` button.
- Secondary action: centered `SKIP` text action.
- Navigation: 3 onboarding dots with the second dot active.
- Visible data: static title and body copy.
- Missing states: page 3 design is pending.

#### Data Mapping

| UI Element | Source | Notes |
| --- | --- | --- |
| Hero image | `assets/images/onboarding/choose-beans.png` | Generated project asset matching screenshot direction. |
| Title | Static copy | `Choose Beans You Love` |
| Description | Static copy | `Single-origin, blends, or decaf. Filter by roast level, flavor notes, and brewing style.` |
| First-time flag | `SharedPreferences[firstTimeKey]` | Set to false when skipped or completed. |
