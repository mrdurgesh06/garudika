import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/dress_item.dart';
import '../widgets/design_card.dart';

class DescribeDesignScreen extends StatefulWidget {
  const DescribeDesignScreen({super.key});

  @override
  State<DescribeDesignScreen> createState() => _DescribeDesignScreenState();
}

class _DescribeDesignScreenState extends State<DescribeDesignScreen> {
  final TextEditingController _textCtrl = TextEditingController();
  bool _showSuggestions = false;
  bool _isLoading = false;

  final List<String> _moodTags = [
    'Elegant', 'Festive', 'Minimalist',
    'Bold', 'Traditional', 'Modern', 'Pastel',
  ];
  final Set<String> _selectedTags = {};

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Garudika AI Stylist',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textDark,
              )),
            const SizedBox(width: 6),
            const Icon(Icons.auto_awesome, size: 16, color: AppColors.gold),
          ],
        ),
        backgroundColor: AppColors.cream,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.darkGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _textCtrl,
                    maxLines: 3,
                    style: GoogleFonts.poppins(fontSize: 14, color: AppColors.white),
                    decoration: InputDecoration(
                      hintText: 'Describe your dream outfit...',
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.white.withOpacity(0.5),
                      ),
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                    cursorColor: AppColors.lightGold,
                  ),
                  const SizedBox(height: 12),
                  // Mood tags inside card
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: _moodTags.map((tag) {
                      final isSelected = _selectedTags.contains(tag);
                      return GestureDetector(
                        onTap: () => setState(() {
                          isSelected ? _selectedTags.remove(tag) : _selectedTags.add(tag);
                        }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.lightGold
                                : Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(tag, style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: isSelected ? AppColors.darkGreen : AppColors.white,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          )),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _getSuggestions,
                      icon: _isLoading
                          ? const SizedBox(
                              width: 16, height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.darkGreen),
                            )
                          : const Icon(Icons.auto_awesome, size: 16),
                      label: Text(_isLoading ? 'Finding styles...' : 'Get Suggestions',
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blush,
                        foregroundColor: AppColors.darkGreen,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Suggestions
            if (_showSuggestions) ...[
              Text('Here are some ideas for you',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textDark,
                )),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.62,
                ),
                itemCount: 4,
                itemBuilder: (ctx, i) => DesignCard(item: DressItem.sampleItems[i]),
              ),
              const SizedBox(height: 16),
              Center(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.darkGreen,
                    side: const BorderSide(color: AppColors.darkGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: Text('View More Designs',
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
                ),
              ),
            ] else ...[
              // Placeholder
              Center(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Icon(Icons.auto_awesome_outlined,
                      size: 60, color: AppColors.sageGreen.withOpacity(0.4)),
                    const SizedBox(height: 16),
                    Text('Apna dream outfit describe karo',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18, fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      )),
                    const SizedBox(height: 8),
                    Text(
                      '"I want an elegant pastel suit\nfor a daytime wedding"',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 13, color: AppColors.textLight,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _getSuggestions() async {
    if (_textCtrl.text.isEmpty && _selectedTags.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Kuch to describe karo ya mood tags chuno!',
            style: GoogleFonts.poppins(fontSize: 13)),
          backgroundColor: AppColors.sageGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) setState(() { _isLoading = false; _showSuggestions = true; });
  }
}
