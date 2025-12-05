import 'package:flutter/material.dart';
import '../models/shop_item.dart';

class ShopItemTile extends StatelessWidget {
  final ShopItem item;
  final bool isSelected;
  final bool canAfford;
  final VoidCallback onTap;

  const ShopItemTile({
    super.key,
    required this.item,
    required this.isSelected,
    required this.canAfford,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selectedColor = isSelected
        ? const Color(0xFF8B6914).withValues(alpha: 0.5)
        : Colors.transparent;
    final textColor = canAfford ? Colors.white : Colors.grey;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: selectedColor,
          border: Border.all(
            color: const Color(0xFF8B6914),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // Imagen del arma
              Container(
                width: 48,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  border: Border.all(
                    color: const Color(0xFF8B6914),
                    width: 1.0,
                  ),
                ),
                child: Image.asset(
                  item.spritePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported,
                      color: Colors.white54,
                      size: 20,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              // Nombre y precio
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Precio
              Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B6914),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${item.price}',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

