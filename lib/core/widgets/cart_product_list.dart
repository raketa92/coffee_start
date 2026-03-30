import 'package:cached_network_image/cached_network_image.dart';
import 'package:coffee_start/core/cache/custom_cache_manager.dart';
import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/cart/domain/entities/cart_item.dart';
import 'package:flutter/material.dart';

class CartProductList extends StatelessWidget {
  final List<CartItemProductEntity> products;

  const CartProductList({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      shrinkWrap: true,
      itemCount: products.length,
      itemBuilder: (context, index) {
        final item = products[index];

        final productName = item.product.name;
        final image = item.product.image;
        final imageUrl = '$productImageUrl/$image';

        final quantity = item.quantity;
        final price = item.product.price;
        final totalProductPrice = price * quantity;

        return _OrderItemRow(
          imageUrl: imageUrl,
          name: productName,
          quantity: quantity,
          totalPrice: totalProductPrice,
        );
      },
    );
  }
}

class _OrderItemRow extends StatelessWidget {
  final String imageUrl;
  final String name;
  final int quantity;
  final num totalPrice;

  const _OrderItemRow({
    required this.imageUrl,
    required this.name,
    required this.quantity,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // ✅ softer than white, matches your purple card vibe
        color: const Color(0xFFF1EEF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            child: CachedNetworkImage(
              height: 78, // ✅ smaller than before
              width: 86,
              imageUrl: imageUrl,
              cacheManager: CustomCacheManager.getInstance(),
              placeholder: (context, url) => Container(
                height: 78,
                width: 86,
                alignment: Alignment.center,
                child: const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 78,
                width: 86,
                alignment: Alignment.center,
                child: const Icon(Icons.error),
              ),
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          // Name + qty pill
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  _QtyPill(quantity: quantity),
                ],
              ),
            ),
          ),

          // Price
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Text(
              '${totalPrice.toString()} TMT',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: Color(0xFF111827),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyPill extends StatelessWidget {
  final int quantity;
  const _QtyPill({required this.quantity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.black12),
      ),
      child: Text(
        'x$quantity',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: Color(0xFF374151),
        ),
      ),
    );
  }
}