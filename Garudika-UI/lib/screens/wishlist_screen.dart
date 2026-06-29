import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/design_card.dart';
import '../models/dress_item.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample wishlist items
    final items = DressItem.sampleItems.take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text('Wishlist', style: GoogleFonts.playfairDisplay(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark,
        )),
        backgroundColor: AppColors.cream,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Clear All', style: GoogleFonts.poppins(
              fontSize: 13, color: AppColors.textLight,
            )),
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64,
                    color: AppColors.blush.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  Text('Wishlist khali hai',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textDark,
                    )),
                  const SizedBox(height: 8),
                  Text('Designs like karo, yahan dikhenge',
                    style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textLight)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.62,
              ),
              itemCount: items.length,
              itemBuilder: (ctx, i) => DesignCard(item: items[i]),
            ),
    );
  }
}
