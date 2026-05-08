# Project Context

## Product

`coffee_start` is a mobile-first Flutter app for browsing coffee shops and products, managing favorites and cart items, checking out, and tracking orders.

## Current App Map

- `main.dart` initializes dependencies, reads onboarding/auth flags from `SharedPreferences`, and chooses the initial route.
- `MainLayout` hosts the primary tab experience: Home, Shops, Liked Products, and Cart.
- Home currently contains search, banners, categories, popular products, and new products.
- Checkout includes contact info, card options, summary, SMS confirmation, payment webview, and order completion screens.
- Orders include list, details, progress/status banners, and live websocket status updates.
- Auth includes sign in, sign up, OTP, account menu, reset password, profile, and security screens.

## Important Files

- App entry: `lib/main.dart`
- Dependency registration: `lib/injection_container.dart`
- Routes: `lib/core/constants/routes.dart`
- Route builder: `lib/config/routes/app_routes.dart`
- Theme: `lib/config/theme/app_theme.dart`
- API constants: `lib/core/constants/constants.dart`
- Storage keys: `lib/core/constants/storage_keys.dart`
- Shared widgets: `lib/core/widgets/`
- Assets: `assets/images/`

## Technical Conventions

- Remote feature flows usually use:
  - Retrofit API service in `data/datasource/remote`
  - Repository implementation in `data/repository`
  - Repository interface in `domain/repository`
  - Use case in `domain/usecases`
  - BLoC in `presentation/bloc/remote`
  - Page/widget in `presentation/pages` or `presentation/widgets`
- Local feature flows usually use:
  - Local service or repository in `data/local` or `data/repository`
  - Use case in `domain/usecases`
  - BLoC in `presentation/bloc/local`
- State classes are a mix of hand-written BLoC classes and Freezed unions. Match the local feature style.
- Generated files must be regenerated, not hand-edited.

## Known Gaps To Respect

- `README.md` is minimal, so specs in `docs/specs/` are the primary source for upcoming work.
- The theme is currently sparse. Avoid large theme rewrites unless the design spec explicitly calls for a design-system pass.
- There are old or alternate widgets/pages, such as `bottom_navbar_old.dart` and `categoriesOld.dart`. Prefer current widgets unless a spec says otherwise.

