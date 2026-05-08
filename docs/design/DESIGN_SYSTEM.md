# Design System Notes

This file captures the shared visual language for translating Pencil designs into Flutter code.

## Current Baseline

- Framework: Flutter Material with `useMaterial3: false`.
- Global scaffold background: white.
- App bars: white background, centered title, gray title/icons, no elevation.
- Current UI uses Material icons, simple cards/blocks, bottom navigation, and image-heavy product/shop lists.
- Assets currently live in `assets/images/`.

## Product Feel

The app should feel like a practical ordering app: fast to scan, clear actions, product-forward imagery, and simple navigation. Avoid making screen implementations look like marketing landing pages.

## Flutter Translation Rules

- Prefer existing shared widgets from `lib/core/widgets/` before creating new UI primitives.
- Use `SafeArea` where content touches system areas.
- Keep scrollable page content in `SingleChildScrollView`, `ListView`, or slivers based on the screen's current pattern.
- Use `CachedNetworkImage` and `CustomCacheManager` for remote product/shop/category images when matching existing behavior.
- Keep actions explicit with `ElevatedButton`, `TextButton`, `IconButton`, or app-specific button widgets.
- Use named route constants from `lib/core/constants/routes.dart`.
- Keep text sizing fixed and responsive through layout constraints, not viewport-scaled font sizes.
- Ensure long names, prices, and addresses do not overflow on narrow devices.

## Visual Tokens To Consolidate

The current app has repeated inline styles. When a redesign touches multiple screens, prefer introducing or reusing constants for:

- Brand/accent colors.
- Text styles for page title, section title, product name, price, metadata, and captions.
- Spacing scale.
- Border radii.
- Button sizes.
- Image aspect ratios.

Do not perform a broad token refactor during a narrow screen implementation unless the spec calls for it.

## Onboarding Direction

- Primary green: `#66C475`.
- Primary text: `#191919`.
- Secondary text: `#6F6F6F`.
- Inactive indicator: `#D8D8D8`.
- Hero image corners: large rounded square, currently `28`.
- Primary onboarding button: full-width, rounded `14`, height around `76` on tall mobile screens.

## Common Screen States

Each designed screen should define these states before implementation:

- Loading: spinner, skeleton, or retained previous data.
- Empty: concise message and next action when possible.
- Error: retry action or visible recovery path.
- Success: normal data state.
- Disabled: unavailable actions, such as checkout without cart items.

## Screenshot Implementation Checklist

- Match hierarchy first: navigation, primary content, secondary content, primary action.
- Match spacing and alignment second.
- Match color and typography third.
- Verify tappable areas are large enough for mobile.
- Check the screenshot against real app constraints: dynamic data, long text, loading/error states, and route arguments.
