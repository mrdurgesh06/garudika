import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class UploadDesignScreen extends StatefulWidget {
  const UploadDesignScreen({super.key});

  @override
  State<UploadDesignScreen> createState() => _UploadDesignScreenState();
}

class _UploadDesignScreenState extends State<UploadDesignScreen> {
  int _currentStep = 0;
  final List<String> _steps = ['Upload', 'Fabric', 'Details', 'Measure', 'Review'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text('Upload Design', style: GoogleFonts.playfairDisplay(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark,
        )),
        backgroundColor: AppColors.cream,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Step indicator
          _buildStepIndicator(),
          const SizedBox(height: 24),
          // Step content
          Expanded(
            child: _currentStep == 0 ? _buildUploadStep() :
                   _currentStep == 1 ? _buildFabricStep() :
                   _buildComingSoonStep(_steps[_currentStep]),
          ),
          // Bottom button
          _buildBottomButton(),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: List.generate(_steps.length, (i) {
          final isDone = i < _currentStep;
          final isCurrent = i == _currentStep;
          return Expanded(
            child: Row(
              children: [
                Column(
                  children: [
                    Container(
                      width: 28, height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone ? AppColors.darkGreen
                            : isCurrent ? AppColors.white
                            : AppColors.divider,
                        border: isCurrent
                            ? Border.all(color: AppColors.darkGreen, width: 2)
                            : null,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(Icons.check, size: 14, color: Colors.white)
                            : Text('${i + 1}', style: GoogleFonts.poppins(
                                fontSize: 11, fontWeight: FontWeight.w600,
                                color: isCurrent ? AppColors.darkGreen : AppColors.textLight,
                              )),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(_steps[i], style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: isCurrent ? AppColors.darkGreen : AppColors.textLight,
                      fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                    )),
                  ],
                ),
                if (i < _steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 1.5,
                      margin: const EdgeInsets.only(bottom: 18),
                      color: isDone ? AppColors.darkGreen : AppColors.divider,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildUploadStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Upload box
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Image picker — backend mein add hoga',
                    style: GoogleFonts.poppins(fontSize: 13)),
                  backgroundColor: AppColors.sageGreen,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.sageGreen.withOpacity(0.4),
                  width: 1.5,
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.cloud_upload_outlined,
                      size: 30, color: AppColors.sageGreen),
                  ),
                  const SizedBox(height: 12),
                  Text('Upload Reference Image',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 16, fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    )),
                  const SizedBox(height: 4),
                  Text('JPG, PNG (Max 10MB)',
                    style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Sample ideas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sample Ideas',
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
              TextButton(onPressed: () {}, child: Text('See All',
                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.darkGreen))),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (ctx, i) => Container(
                width: 100, height: 130,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.checkroom_outlined, size: 32,
                      color: AppColors.sageGreen.withOpacity(0.6)),
                    const SizedBox(height: 6),
                    Text('Style ${i + 1}', style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.textLight)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Note
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.lightGold.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.lightGold.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, size: 16, color: AppColors.gold),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Jitni clear image hogi, utna better result milega.',
                    style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMedium),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFabricStep() {
    final fabrics = [
      {'name': 'Georgette', 'desc': 'Light & flowy', 'icon': Icons.waves},
      {'name': 'Silk', 'desc': 'Premium sheen', 'icon': Icons.auto_awesome},
      {'name': 'Cotton', 'desc': 'Comfortable', 'icon': Icons.eco_outlined},
      {'name': 'Chiffon', 'desc': 'Sheer & elegant', 'icon': Icons.filter_drama_outlined},
      {'name': 'Velvet', 'desc': 'Rich texture', 'icon': Icons.texture},
      {'name': 'Own Fabric', 'desc': 'Send your fabric', 'icon': Icons.upload_outlined},
    ];

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 1.6,
        mainAxisSpacing: 12, crossAxisSpacing: 12,
      ),
      itemCount: fabrics.length,
      itemBuilder: (ctx, i) {
        final f = fabrics[i];
        return Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(f['icon'] as IconData, size: 28, color: AppColors.sageGreen),
              const SizedBox(height: 8),
              Text(f['name'] as String, style: GoogleFonts.poppins(
                fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
              Text(f['desc'] as String, style: GoogleFonts.poppins(
                fontSize: 11, color: AppColors.textLight)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildComingSoonStep(String stepName) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction_outlined, size: 60, color: AppColors.sageGreen.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text('$stepName step', style: GoogleFonts.playfairDisplay(
            fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textDark)),
          const SizedBox(height: 8),
          Text('Next phase mein add hoga', style: GoogleFonts.poppins(
            fontSize: 14, color: AppColors.textLight)),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          if (_currentStep > 0) ...[
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _currentStep--),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.darkGreen,
                  side: const BorderSide(color: AppColors.darkGreen),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('Back', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                if (_currentStep < _steps.length - 1) {
                  setState(() => _currentStep++);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Order placed! (demo)', style: GoogleFonts.poppins(fontSize: 13)),
                      backgroundColor: AppColors.darkGreen,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      margin: const EdgeInsets.all(16),
                    ),
                  );
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _currentStep < _steps.length - 1
                        ? 'Next: Choose ${_steps[_currentStep + 1]}'
                        : 'Place Order',
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
