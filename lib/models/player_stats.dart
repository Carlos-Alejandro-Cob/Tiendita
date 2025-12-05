import 'shop_item.dart';

class PlayerStats {
  int coins;
  Map<String, int> inventory; // itemId -> cantidad

  PlayerStats({
    this.coins = 1000,
    Map<String, int>? inventory,
  }) : inventory = inventory ?? {};

  /// Intenta comprar un ítem
  /// Retorna true si la compra fue exitosa, false si falló
  bool purchaseItem(ShopItem item) {
    if (coins >= item.price) {
      coins -= item.price;
      inventory[item.id] = (inventory[item.id] ?? 0) + item.quantity;
      return true;
    }
    return false;
  }

  /// Obtiene la cantidad de un ítem en el inventario
  int getItemQuantity(String itemId) {
    return inventory[itemId] ?? 0;
  }

  /// Verifica si el jugador puede comprar un ítem
  bool canAfford(ShopItem item) {
    return coins >= item.price;
  }
}

