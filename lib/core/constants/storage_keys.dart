const String likedProductsLocalStorageKey = 'liked_products';
const String cartItemsLocalStorageKey = 'cart_items';
const String cardsLocalStorageKey = 'cards';
const String userOrderGuidsKey = 'userOrderGuids';
const String userRegisteredKey = 'userRegistered';
const String accessTokenKey = 'accessToken';
const String refreshTokenKey = 'refreshToken';
const String firstTimeKey = 'firstTime';
const String isGuestKey = 'isGuest';
const String loggedInKey = 'loggedIn';

String checkoutDataStorageKey(String shopGuid) =>
    'checkoutDataStorageKey_$shopGuid';
