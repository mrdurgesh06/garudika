import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/garudika_logo.dart';
import '../models/dress_item.dart';
import '../widgets/design_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _occasions = ['Wedding', 'Party', 'Office', 'Festival', 'Casual'];
  String _selectedOccasion = 'Wedding';
  final List<DressItem> _allItems = DressItem.sampleItems;

  List<DressItem> get _filteredItems => _allItems
      .where((d) => d.occasion == _selectedOccasion)
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        slivers: [
          // ── AppBar ──
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: AppColors.cream,
            elevation: 0,
            titleSpacing: 0,
            leading: IconButton(
              icon: const Icon(Icons.menu, color: AppColors.textDark, size: 24),
              onPressed: () {},
            ),
            title: const GarudikaLogo(size: 'small'),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: AppColors.textDark, size: 24),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined,
                    color: AppColors.textDark, size: 24),
                onPressed: () {},
              ),
              const SizedBox(width: 4),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                _buildSearchBar(),
                const SizedBox(height: 16),
                _buildHeroBanner(),
                const SizedBox(height: 28),
                _buildOrderOptions(),
                const SizedBox(height: 28),
                _buildOccasionSection(),
                const SizedBox(height: 24),
                _buildCollectionGrid(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Search Bar ──
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8, offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(Icons.search, color: AppColors.textLight, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Search for styles, occasions...',
                style: GoogleFonts.poppins(
                  fontSize: 14, color: AppColors.textLight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Hero Banner ──
  Widget _buildHeroBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 200,
          decoration: const BoxDecoration(color: AppColors.sageGreen),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background pattern
              CustomPaint(painter: _BannerBgPainter()),
              // Model image - right side
              Positioned(
                right: 0, top: 0, bottom: 0,
                width: 160,
                child: Image.asset(
                  'assets/images/banners/banner_model.png',
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, e, s) => Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.sageGreen,
                          AppColors.darkGreen.withOpacity(0.7),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(Icons.checkroom_outlined,
                        size: 60, color: Colors.white30),
                  ),
                ),
              ),
              // Gradient overlay on right
              Positioned(
                right: 0, top: 0, bottom: 0, width: 170,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.sageGreen, Colors.transparent],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              // Text content - left side
              Positioned(
                left: 20, top: 0, bottom: 0,
                width: MediaQuery.of(context).size.width * 0.55,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Custom Fashion,\nDelivered to\nYour Door',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22, fontWeight: FontWeight.w700,
                        color: Colors.white, height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/catalog'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 9),
                        decoration: BoxDecoration(
                          color: AppColors.lightGold,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'EXPLORE NOW',
                          style: GoogleFonts.poppins(
                            fontSize: 11, fontWeight: FontWeight.w700,
                            color: AppColors.darkGreen, letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Dots indicator
              Positioned(
                bottom: 12, left: 20,
                child: Row(
                  children: List.generate(4, (i) => Container(
                    width: i == 0 ? 16 : 6, height: 6,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                      color: i == 0
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Order Options ──
  Widget _buildOrderOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'How would you like to order?',
            style: GoogleFonts.playfairDisplay(
              fontSize: 17, fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(child: _OrderCard(
                icon: Icons.image_outlined,
                title: 'Upload\nDesign',
                subtitle: 'Upload any\nreference image',
                onTap: () => Navigator.pushNamed(context, '/upload-design'),
              )),
              const SizedBox(width: 12),
              Expanded(child: _OrderCard(
                icon: Icons.checkroom_outlined,
                title: 'Customize\nCollection',
                subtitle: 'Browse & customize\nour designs',
                onTap: () => Navigator.pushNamed(context, '/catalog'),
              )),
              const SizedBox(width: 12),
              Expanded(child: _OrderCard(
                icon: Icons.auto_awesome_outlined,
                title: 'Describe Your\nDream Outfit',
                subtitle: 'Tell us your idea,\nwe design for you',
                onTap: () => Navigator.pushNamed(context, '/describe-design'),
              )),
            ],
          ),
        ),
      ],
    );
  }

  // ── Occasion Section ──
  Widget _buildOccasionSection() {
    // Icons for each occasion
    const occasionIcons = {
      'Wedding': Icons.diversity_1_outlined,
      'Party': Icons.celebration_outlined,
      'Office': Icons.work_outline,
      'Festival': Icons.auto_awesome_outlined,
      'Casual': Icons.weekend_outlined,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shop by Occasion',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17, fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                )),
              TextButton(
                onPressed: () {},
                child: Text('View All',
                  style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.darkGreen,
                    fontWeight: FontWeight.w500,
                  )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _occasions.length,
            itemBuilder: (ctx, i) {
              final occ = _occasions[i];
              final isSelected = _selectedOccasion == occ;
              return GestureDetector(
                onTap: () => setState(() => _selectedOccasion = occ),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    children: [
                      Container(
                        width: 60, height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? AppColors.darkGreen
                              : Colors.white,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.darkGreen
                                : AppColors.divider,
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: AppColors.darkGreen.withOpacity(0.25),
                              blurRadius: 8, offset: const Offset(0, 3),
                            )
                          ] : [],
                        ),
                        child: Icon(
                          occasionIcons[occ] ?? Icons.star_outline,
                          size: 24,
                          color: isSelected
                              ? AppColors.lightGold
                              : AppColors.textLight,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(occ,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected
                              ? AppColors.darkGreen
                              : AppColors.textMedium,
                        )),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Collection Grid ──
  Widget _buildCollectionGrid() {
    final items = _filteredItems.isEmpty ? _allItems.take(4).toList() : _filteredItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$_selectedOccasion Collection',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17, fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                )),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/catalog'),
                child: Text('View All',
                  style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.darkGreen,
                    fontWeight: FontWeight.w500,
                  )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.65,
          ),
          itemCount: items.length > 4 ? 4 : items.length,
          itemBuilder: (ctx, i) => DesignCard(item: items[i]),
        ),
      ],
    );
  }
}

// ── Order Option Card ──
class _OrderCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OrderCard({
    required this.icon, required this.title,
    required this.subtitle, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8, offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: AppColors.blush.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.sageGreen, size: 22),
            ),
            const SizedBox(height: 10),
            Text(title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11.5, fontWeight: FontWeight.w600,
                color: AppColors.textDark, height: 1.3,
              )),
            const SizedBox(height: 4),
            Text(subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 9.5, color: AppColors.textLight, height: 1.4,
              )),
          ],
        ),
      ),
    );
  }
}

// ── Banner Background Painter ──
class _BannerBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.05);
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.2), 80, paint);
    canvas.drawCircle(Offset(size.width * 0.9, size.height * 0.85), 50, paint);

    // Subtle leaf pattern
    final leafPaint = Paint()
      ..color = Colors.white.withOpacity(0.07)
      ..style = PaintingStyle.fill;
    final leafPath = Path()
      ..moveTo(size.width * 0.6, 0)
      ..quadraticBezierTo(
          size.width * 0.9, size.height * 0.4,
          size.width * 0.7, size.height)
      ..quadraticBezierTo(
          size.width * 0.5, size.height * 0.6,
          size.width * 0.6, 0)
      ..close();
    canvas.drawPath(leafPath, leafPaint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
