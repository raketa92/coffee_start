const String likedProductsLocalStorageKey = 'liked_products';
const String cartItemsLocalStorageKey = 'cart_items';
const String cardsLocalStorageKey = 'cards';
const String userOrderGuidsKey = 'userOrderGuids';
const String userRegisteredKey = 'userRegistered';

String checkoutDataStorageKey(String shopGuid) =>
    'checkoutDataStorageKey_$shopGuid';
