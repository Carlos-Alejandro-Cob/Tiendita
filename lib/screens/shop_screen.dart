import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/shop_item.dart';
import '../providers/shop_provider.dart';
import '../widgets/pixel_border.dart';
import '../widgets/shop_item_tile.dart';
import '../widgets/coin_display.dart';
import '../widgets/portal_effect.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Fondo casi negro
      body: SafeArea(
        child: Consumer<ShopProvider>(
          builder: (context, shopProvider, child) {
            return Row(
              children: [
                // Panel izquierdo - Lista de ítems
                Expanded(
                  flex: 1,
                  child: _buildLeftPanel(context, shopProvider),
                ),
                // Panel derecho - Vista previa
                Expanded(
                  flex: 2,
                  child: _buildRightPanel(context, shopProvider),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLeftPanel(BuildContext context, ShopProvider shopProvider) {
    return OrnateBorder(
      backgroundColor: const Color(0xFF2A1F0A),
      child: Column(
        children: [
          // Banner del título
          _buildTitleBanner(shopProvider),
          // Lista de ítems
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(4),
              itemCount: ShopItem.availableItems.length,
              itemBuilder: (context, index) {
                final item = ShopItem.availableItems[index];
                final isSelected = shopProvider.selectedItem?.id == item.id;
                final canAfford = shopProvider.canAfford(item);

                return ShopItemTile(
                  item: item,
                  isSelected: isSelected,
                  canAfford: canAfford,
                  onTap: () => shopProvider.selectItem(item),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleBanner(ShopProvider shopProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.red.shade900,
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF8B6914),
            width: 2.0,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(
            child: Text(
              "TIENDA DE ARMAS",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
              ),
            ),
          ),
          CoinDisplay(coins: shopProvider.coins),
        ],
      ),
    );
  }

  Widget _buildRightPanel(BuildContext context, ShopProvider shopProvider) {
    final selectedItem = shopProvider.selectedItem;

    return OrnateBorder(
      backgroundColor: const Color(0xFF1A1A1A),
      child: Column(
        children: [
          // Barra superior con monedas
          Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.centerRight,
            child: CoinDisplay(coins: shopProvider.coins),
          ),
          // Área de vista previa
          Expanded(
            child: selectedItem != null
                ? _buildItemPreview(context, selectedItem, shopProvider)
                : _buildOwnerPreview(),
          ),
          // Texto descriptivo
          _buildDescriptionText(),
        ],
      ),
    );
  }

  Widget _buildItemPreview(
    BuildContext context,
    ShopItem item,
    ShopProvider shopProvider,
  ) {
    return Row(
      children: [
        // Dueño de la tienda (siempre visible)
        Expanded(
          flex: 1,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFF8B6914),
                    width: 2.0,
                  ),
                ),
                child: PortalEffect(
                  width: 250,
                  height: 250,
                  child: Center(
                    child: Image.asset(
                      'assets/images/dueñotienda.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          color: Colors.white54,
                          size: 80,
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Frase del dueño
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    border: Border.all(
                      color: const Color(0xFF8B6914),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item.ownerQuote,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      letterSpacing: 0.5,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        // Información del arma
        Expanded(
          flex: 1,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Imagen del arma
              Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  border: Border.all(
                    color: const Color(0xFF8B6914),
                    width: 2.0,
                  ),
                ),
                child: Image.asset(
                  item.spritePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.white54,
                        size: 80,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // Nombre del ítem
              Text(
                item.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Descripción
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  item.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),
              // Precio
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CoinDisplay(coins: item.price),
                ],
              ),
              const SizedBox(height: 16),
              // Botón de compra
              ElevatedButton(
                onPressed: shopProvider.canAfford(item)
                    ? () {
                        final success = shopProvider.purchaseItem(item);
                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('¡${item.name} comprado!'),
                              backgroundColor: Colors.green,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No tienes suficientes monedas'),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B6914),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  'COMPRAR',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOwnerPreview() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Imagen del dueño de la tienda con efecto portal
        Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFF8B6914),
              width: 2.0,
            ),
          ),
          child: PortalEffect(
            width: 300,
            height: 300,
            child: Center(
              child: Image.asset(
                'assets/images/dueñotienda.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.person,
                    color: Colors.white54,
                    size: 80,
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Bienvenido a la tienda',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Selecciona un arma para ver los detalles',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionText() {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: const Text(
        "SOLO LAS MEJORES ARMAS PARA TU COLECCIÓN!\nARMAS DE FUEGO Y CUERPO A CUERPO DE ALTA CALIDAD!",
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          letterSpacing: 0.5,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

