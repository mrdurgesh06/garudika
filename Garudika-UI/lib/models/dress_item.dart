class DressItem {
  final String id;
  final String name;
  final double price;
  final String fabric;
  final String occasion;
  final String imageUrl;          // network fallback
  final String? localImagePath;   // assets/images/products/xxx.jpg
  bool isWishlisted;

  DressItem({
    required this.id,
    required this.name,
    required this.price,
    required this.fabric,
    required this.occasion,
    this.imageUrl = '',
    this.localImagePath,
    this.isWishlisted = false,
  });

  // ------------------------------------------------------------------
  // Sample data — localImagePath pe apni images daalo:
  //   assets/images/products/lehenga_sage.jpg  etc.
  // ------------------------------------------------------------------
  static List<DressItem> get sampleItems => [
    DressItem(
      id: '1', name: 'Sage Green Lehenga', price: 12500,
      fabric: 'Georgette', occasion: 'Wedding',
      localImagePath: 'assets/images/products/lehenga_sage.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400',
    ),
    DressItem(
      id: '2', name: 'Blush Pink Anarkali', price: 7800,
      fabric: 'Silk', occasion: 'Wedding',
      localImagePath: 'assets/images/products/anarkali_blush.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400',
    ),
    DressItem(
      id: '3', name: 'Ivory Embroidered Suit', price: 3450,
      fabric: 'Cotton Silk', occasion: 'Office',
      localImagePath: 'assets/images/products/suit_ivory.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1619072070665-2f2a4c7d0f60?w=400',
    ),
    DressItem(
      id: '4', name: 'Lavender Sharara Set', price: 6900,
      fabric: 'Chiffon', occasion: 'Party',
      localImagePath: 'assets/images/products/sharara_lavender.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400',
    ),
    DressItem(
      id: '5', name: 'Golden Banarasi Lehenga', price: 18500,
      fabric: 'Banarasi Silk', occasion: 'Wedding',
      localImagePath: 'assets/images/products/lehenga_banarasi.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400',
    ),
    DressItem(
      id: '6', name: 'Mint Green Kurti Set', price: 2200,
      fabric: 'Linen', occasion: 'Casual',
      localImagePath: 'assets/images/products/kurti_mint.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400',
    ),
    DressItem(
      id: '7', name: 'Red Embellished Anarkali', price: 9200,
      fabric: 'Velvet', occasion: 'Festival',
      localImagePath: 'assets/images/products/anarkali_red.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400',
    ),
    DressItem(
      id: '8', name: 'Navy Blue Salwar Suit', price: 4100,
      fabric: 'Crepe', occasion: 'Office',
      localImagePath: 'assets/images/products/salwar_navy.jpg',
      imageUrl: 'https://images.unsplash.com/photo-1619072070665-2f2a4c7d0f60?w=400',
    ),
  ];
}
