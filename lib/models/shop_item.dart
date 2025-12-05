enum WeaponType {
  melee,
  firearm,
}

class ShopItem {
  final String id;
  final String name;
  final int price;
  final String description;
  final String spritePath;
  final int quantity;
  final WeaponType weaponType;
  final String ownerQuote; // Frase que dice el dueño sobre el arma

  ShopItem({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.spritePath,
    this.quantity = 1,
    required this.weaponType,
    required this.ownerQuote,
  });

  // Lista estática de armas disponibles
  static List<ShopItem> availableItems = [
    // Armas cuerpo a cuerpo
    ShopItem(
      id: 'arco',
      name: 'ARCO',
      price: 150,
      description: 'Un arco tradicional de alta calidad. Perfecto para caza y combate a distancia.',
      spritePath: 'assets/Armas cuerpo a cuerpo/arco.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Te interesa el arco, ya veo. Ideal para usuarios que les gusta tener el control desde la distancia.',
    ),
    ShopItem(
      id: 'ballesta',
      name: 'BALLESTA',
      price: 200,
      description: 'Ballesta de precisión con mecanismo mejorado. Mayor potencia que un arco.',
      spritePath: 'assets/Armas cuerpo a cuerpo/ballesta.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Una ballesta excelente. Mayor potencia que un arco tradicional, perfecta para quienes buscan precisión letal.',
    ),
    ShopItem(
      id: 'espada',
      name: 'ESPADA',
      price: 120,
      description: 'Espada clásica de acero templado. Balance perfecto entre velocidad y daño.',
      spritePath: 'assets/Armas cuerpo a cuerpo/espada.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Una espada clásica, siempre confiable. El balance perfecto para cualquier guerrero.',
    ),
    ShopItem(
      id: 'espada_larga',
      name: 'ESPADA LARGA',
      price: 180,
      description: 'Espada larga de dos manos. Mayor alcance y poder destructivo.',
      spritePath: 'assets/Armas cuerpo a cuerpo/espada larga.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'La espada larga, para los que buscan poder destructivo. Mayor alcance, mayor impacto.',
    ),
    ShopItem(
      id: 'hacha',
      name: 'HACHA',
      price: 140,
      description: 'Hacha de combate pesada. Ideal para romper defensas y armaduras.',
      spritePath: 'assets/Armas cuerpo a cuerpo/hacha.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Un hacha de combate. Perfecta para romper defensas y abrirse paso entre enemigos.',
    ),
    ShopItem(
      id: 'maza',
      name: 'MAZA',
      price: 100,
      description: 'Maza contundente. Causa daño devastador a corta distancia.',
      spritePath: 'assets/Armas cuerpo a cuerpo/maza.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Una maza contundente. Simple pero efectiva, causa daño devastador a corta distancia.',
    ),
    ShopItem(
      id: 'sable',
      name: 'SABLE',
      price: 130,
      description: 'Sable curvo de hoja fina. Rápido y letal en manos expertas.',
      spritePath: 'assets/Armas cuerpo a cuerpo/sable.png',
      weaponType: WeaponType.melee,
      ownerQuote: 'Un sable elegante y rápido. Letal en manos expertas, perfecto para combate ágil.',
    ),
    // Armas de fuego
    ShopItem(
      id: 'ak47',
      name: 'AK-47',
      price: 500,
      description: 'Rifle de asalto legendario. Alta cadencia de fuego y confiabilidad.',
      spritePath: 'assets/Armas de fuego/AK 47 [96x48].png',
      weaponType: WeaponType.firearm,
      ownerQuote: 'El AK-47, una leyenda. Alta cadencia de fuego y confiabilidad incomparable. La favorita de muchos.',
    ),
    ShopItem(
      id: 'glock_p80',
      name: 'GLOCK P80',
      price: 300,
      description: 'Pistola semiautomática moderna. Precisión y capacidad de munición.',
      spritePath: 'assets/Armas de fuego/Glock - P80 [64x48].png',
      weaponType: WeaponType.firearm,
      ownerQuote: 'La Glock P80, moderna y precisa. Gran capacidad de munición, perfecta para situaciones intensas.',
    ),
    ShopItem(
      id: 'revolver_colt45',
      name: 'REVOLVER COLT 45',
      price: 250,
      description: 'Revolver clásico de seis tiros. Potencia y estilo atemporal.',
      spritePath: 'assets/Armas de fuego/Revolver - Colt 45 [64x32].png',
      weaponType: WeaponType.firearm,
      ownerQuote: 'El Colt 45, un clásico atemporal. Potencia pura y estilo que nunca pasa de moda.',
    ),
    ShopItem(
      id: 'mp5a3',
      name: 'SUBMACHINE MP5A3',
      price: 400,
      description: 'Subfusil compacto de alta precisión. Ideal para combate cercano.',
      spritePath: 'assets/Armas de fuego/Submachine - MP5A3 [80x48].png',
      weaponType: WeaponType.firearm,
      ownerQuote: 'El MP5A3, compacto y preciso. Ideal para combate cercano, favorito de los profesionales.',
    ),
  ];
}

