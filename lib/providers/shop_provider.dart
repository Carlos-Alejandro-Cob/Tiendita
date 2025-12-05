import 'package:flutter/foundation.dart';
import '../models/shop_item.dart';
import '../models/player_stats.dart';

class ShopProvider with ChangeNotifier {
  final PlayerStats _playerStats = PlayerStats();
  ShopItem? _selectedItem;

  PlayerStats get playerStats => _playerStats;
  ShopItem? get selectedItem => _selectedItem;
  int get coins => _playerStats.coins;

  /// Selecciona un ítem para mostrar en la vista previa
  void selectItem(ShopItem item) {
    _selectedItem = item;
    notifyListeners();
  }

  /// Intenta comprar el ítem seleccionado
  bool purchaseSelectedItem() {
    if (_selectedItem == null) return false;
    
    bool success = _playerStats.purchaseItem(_selectedItem!);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  /// Intenta comprar un ítem específico
  bool purchaseItem(ShopItem item) {
    bool success = _playerStats.purchaseItem(item);
    if (success) {
      notifyListeners();
    }
    return success;
  }

  /// Verifica si el jugador puede comprar un ítem
  bool canAfford(ShopItem item) {
    return _playerStats.canAfford(item);
  }
}

