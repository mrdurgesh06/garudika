import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/dress_item.dart';

class DesignCard extends StatefulWidget {
  final DressItem item;
  const DesignCard({super.key, required this.item});

  @override
  State<DesignCard> createState() => _DesignCardState();
}

class _DesignCardState extends State<DesignCard> {
  bool _wishlisted = false;

  @override
  void initState() {
    super.initState();
    _wishlisted = widget.item.isWishlisted;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 12, offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image ──
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: _buildImage(),
                  ),
                  // Occasion badge
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.darkGreen.withOpacity(0.88),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(widget.item.occasion,
                        style: GoogleFonts.poppins(
                          fontSize: 9, color: Colors.white,
                          fontWeight: FontWeight.w500,
                        )),
                    ),
                  ),
                  // Wishlist button
                  Positioned(
                    top: 6, right: 6,
                    child: GestureDetector(
                      onTap: () => setState(() => _wishlisted = !_wishlisted),
                      child: Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.92),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          _wishlisted
                              ? Icons.favorite
                              : Icons.favorite_outline,
                          size: 16,
                          color: _wishlisted
                              ? Colors.red.shade400
                              : AppColors.textLight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ── Details ──
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.item.name,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 13, fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(widget.item.fabric,
                    style: GoogleFonts.poppins(
                      fontSize: 10.5, color: AppColors.textLight,
                    )),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('₹${_fmt(widget.item.price)}',
                        style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w700,
                          color: AppColors.darkGreen,
                        )),
                      Icon(Icons.favorite_outline,
                        size: 18, color: AppColors.textLight),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    // Local asset image agar ho
    if (widget.item.localImagePath != null) {
      return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Image.asset(
          widget.item.localImagePath!,
          fit: BoxFit.cover,
          errorBuilder: (ctx, e, s) => _placeholder(),
        ),
      );
    }
    // Network image fallback
    if (widget.item.imageUrl.isNotEmpty) {
      return SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: CachedNetworkImage(
          imageUrl: widget.item.imageUrl,
          fit: BoxFit.cover,
          placeholder: (ctx, url) => _shimmer(),
          errorWidget: (ctx, url, err) => _placeholder(),
        ),
      );
    }
    return _placeholder();
  }

  Widget _shimmer() {
    return Container(
      color: AppColors.cream,
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: 1.5, color: AppColors.sageGreen,
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.cream,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.checkroom_outlined,
            size: 44, color: AppColors.sageGreen.withOpacity(0.4)),
          const SizedBox(height: 6),
          Text('Garudika',
            style: GoogleFonts.playfairDisplay(
              fontSize: 11, color: AppColors.textLight,
            )),
        ],
      ),
    );
  }

  String _fmt(double price) => price.toInt().toString().replaceAllMapped(
    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
}
