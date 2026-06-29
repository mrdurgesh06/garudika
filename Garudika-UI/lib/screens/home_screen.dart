import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/garudika_logo.dart';
import '../widgets/occasion_chip.dart';
import '../widgets/design_card.dart';
import '../models/dress_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  final List<String> _occasions = ['Wedding', 'Party', 'Office', 'Festival', 'Casual'];
  String _selectedOccasion = 'Wedding';

  final List<DressItem> _featuredItems = DressItem.sampleItems;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 16),
                _buildHeroBanner(),
                const SizedBox(height: 24),
                _buildOrderOptions(),
                const SizedBox(height: 24),
                _buildOccasionSection(),
                const SizedBox(height: 24),
                _buildFeaturedSection(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.cream,
      elevation: 0,
      title: const GarudikaLogo(size: 'small'),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.textDark),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.textDark),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
      ],
      leading: IconButton(
        icon: const Icon(Icons.menu, color: AppColors.textDark),
        onPressed: () {},
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for styles, occasions...',
          prefixIcon: const Icon(Icons.search, color: AppColors.textLight, size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.sageGreen,
      ),
      child: Stack(
        children: [
          // Decorative pattern
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CustomPaint(painter: _BannerPatternPainter()),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Custom Fashion,',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22, fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  'Delivered to\nYour Door',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 22, fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/catalog'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightGold,
                    foregroundColor: AppColors.darkGreen,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    textStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('EXPLORE NOW'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'How would you like to order?',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18, fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(child: _OrderOptionCard(
                icon: Icons.image_outlined,
                title: 'Upload\nDesign',
                subtitle: 'Upload any\nreference image',
                onTap: () => Navigator.pushNamed(context, '/upload-design'),
              )),
              const SizedBox(width: 10),
              Expanded(child: _OrderOptionCard(
                icon: Icons.checkroom_outlined,
                title: 'Customize\nCollection',
                subtitle: 'Browse & customize\nour designs',
                onTap: () => Navigator.pushNamed(context, '/catalog'),
              )),
              const SizedBox(width: 10),
              Expanded(child: _OrderOptionCard(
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

  Widget _buildOccasionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shop by Occasion',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18, fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text('View All',
                  style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.darkGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _occasions.length,
            itemBuilder: (ctx, i) => OccasionChip(
              label: _occasions[i],
              isSelected: _selectedOccasion == _occasions[i],
              onTap: () => setState(() => _selectedOccasion = _occasions[i]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedSection() {
    final filtered = _selectedOccasion == 'All'
        ? _featuredItems
        : _featuredItems.where((d) => d.occasion == _selectedOccasion || d.occasion == 'All').toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$_selectedOccasion Collection',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18, fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/catalog'),
                child: Text('View All',
                  style: GoogleFonts.poppins(fontSize: 13, color: AppColors.darkGreen, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.62,
          ),
          itemCount: filtered.length > 4 ? 4 : filtered.length,
          itemBuilder: (ctx, i) => DesignCard(item: filtered[i]),
        ),
      ],
    );
  }
}

class _OrderOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _OrderOptionCard({
    required this.icon, required this.title,
    required this.subtitle, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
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
          children: [
            Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                color: AppColors.cream,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.blush.withOpacity(0.5)),
              ),
              child: Icon(icon, color: AppColors.sageGreen, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              title, textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11, fontWeight: FontWeight.w600,
                color: AppColors.textDark, height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle, textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 9.5, color: AppColors.textLight, height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BannerPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..style = PaintingStyle.fill;
    // Decorative circles
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.3), 60, paint);
    canvas.drawCircle(Offset(size.width * 0.75, size.height * 0.8), 40, paint);
    canvas.drawCircle(Offset(size.width * 0.95, size.height * 0.7), 30, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
