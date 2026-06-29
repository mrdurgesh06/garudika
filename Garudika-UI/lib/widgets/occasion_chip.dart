import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

const Map<String, IconData> _occasionIcons = {
  'Wedding': Icons.diversity_1_outlined,
  'Party': Icons.celebration_outlined,
  'Office': Icons.work_outline,
  'Festival': Icons.auto_awesome_outlined,
  'Casual': Icons.weekend_outlined,
};

class OccasionChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const OccasionChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12, left: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.darkGreen : AppColors.white,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: isSelected ? AppColors.darkGreen : AppColors.divider,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppColors.darkGreen.withOpacity(0.2),
              blurRadius: 8, offset: const Offset(0, 2),
            )
          ] : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _occasionIcons[label] ?? Icons.star_outline,
              size: 20,
              color: isSelected ? AppColors.lightGold : AppColors.textLight,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.white : AppColors.textMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
