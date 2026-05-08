# App Baseline Spec

## Status

- Owner: Project owner
- Created: 2026-05-06
- Status: Living baseline

## Product Summary

`coffee_start` lets users browse coffee shops and products, save liked products, manage a cart, choose payment details, place orders, and track order status.

## Primary User Flows

1. First-time user opens onboarding, then signs in or continues as configured by auth state.
2. Returning or guest user lands on the main tab layout.
3. User browses home content: search, banners, categories, popular products, and new products.
4. User opens category, shop, or product details.
5. User adds products to cart or removes them.
6. User starts checkout, enters contact/payment information, confirms, and completes payment.
7. User views orders and live order progress.
8. User manages account, profile, security, and saved cards.

## Existing Navigation

- `/` -> `MainLayout`
- `/products_by_category` -> products in a category
- `/product_details` -> product details
- `/shops` -> shops list
- `/shop_details` -> shop details
- `/favourites` -> liked products
- `/orders` -> orders list
- `/order_details` -> order details
- `/cart` -> cart
- `/checkout` -> checkout stepper
- `/cards` -> saved cards
- `/onboarding` -> onboarding
- `/sign_in` -> sign in
- `/sign_up` -> sign up
- `/account_menu` -> account menu
- `/profile` -> user profile
- `/security` -> security
- `/forgot_password` -> reset password entry
- `/otp` -> OTP verification
- `/ws` -> websocket diagnostics/status screen

## Global UX Requirements

- Mobile-first layout.
- Product and shop images should be visible and meaningful when available.
- Primary actions should be clear and reachable.
- Long product names, shop names, prices, phone numbers, and addresses must not overflow.
- Every remote-data screen needs loading, success, error, and empty handling.
- Checkout and order flows need disabled states where user input or data is incomplete.

## Data And State

- Remote data uses repositories and use cases backed by Retrofit API services.
- Cart, liked products, cards, checkout state, and some order/auth state use local or hydrated storage.
- App startup reads first-time, guest, and logged-in flags from `SharedPreferences`.
- API base URL is supplied through `--dart-define=baseUrl=<api-base-url>`.

## Design Source

- Current source of design truth is Pencil screenshots pasted into the AI conversation.
- Each screenshot-driven implementation should create or update a feature spec and add handoff notes in `docs/design/PENCIL_HANDOFF.md`.
- Shared visual decisions discovered during redesign should be recorded in `docs/design/DESIGN_SYSTEM.md`.

## Technical Acceptance Baseline

- Existing architecture is preserved unless a spec explicitly calls for a refactor.
- Dependency injection is updated for new services, repositories, use cases, and BLoCs.
- Routes are added through route constants and `AppRoutes`.
- Generated files are regenerated from source.
- `dart analyze` should pass before delivery unless documented.

