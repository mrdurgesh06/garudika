class DressItem {
  final String id;
  final String name;
  final double price;
  final String fabric;
  final String occasion;
  final String imageUrl;
  bool isWishlisted;

  DressItem({
    required this.id,
    required this.name,
    required this.price,
    required this.fabric,
    required this.occasion,
    required this.imageUrl,
    this.isWishlisted = false,
  });

  static List<DressItem> get sampleItems => [
    DressItem(
      id: '1',
      name: 'Sage Green Lehenga',
      price: 12500,
      fabric: 'Georgette',
      occasion: 'Wedding',
      imageUrl: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400',
    ),
    DressItem(
      id: '2',
      name: 'Blush Pink Anarkali',
      price: 7800,
      fabric: 'Silk',
      occasion: 'Wedding',
      imageUrl: 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400',
    ),
    DressItem(
      id: '3',
      name: 'Ivory Embroidered Suit',
      price: 3450,
      fabric: 'Cotton Silk',
      occasion: 'Office',
      imageUrl: 'https://images.unsplash.com/photo-1619072070665-2f2a4c7d0f60?w=400',
    ),
    DressItem(
      id: '4',
      name: 'Lavender Sharara Set',
      price: 6900,
      fabric: 'Chiffon',
      occasion: 'Party',
      imageUrl: 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400',
    ),
    DressItem(
      id: '5',
      name: 'Golden Banarasi Lehenga',
      price: 18500,
      fabric: 'Banarasi Silk',
      occasion: 'Wedding',
      imageUrl: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=400',
    ),
    DressItem(
      id: '6',
      name: 'Mint Green Kurti Set',
      price: 2200,
      fabric: 'Linen',
      occasion: 'Casual',
      imageUrl: 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400',
    ),
    DressItem(
      id: '7',
      name: 'Red Embellished Anarkali',
      price: 9200,
      fabric: 'Velvet',
      occasion: 'Festival',
      imageUrl: 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?w=400',
    ),
    DressItem(
      id: '8',
      name: 'Navy Blue Salwar Suit',
      price: 4100,
      fabric: 'Crepe',
      occasion: 'Office',
      imageUrl: 'https://images.unsplash.com/photo-1619072070665-2f2a4c7d0f60?w=400',
    ),
  ];
}
