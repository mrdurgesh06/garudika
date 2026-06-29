import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text('My Profile', style: GoogleFonts.playfairDisplay(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark,
        )),
        backgroundColor: AppColors.cream,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.textDark),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Avatar & name
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.sageGreen.withOpacity(0.2),
                      border: Border.all(color: AppColors.gold, width: 2),
                    ),
                    child: const Icon(Icons.person_outline,
                      size: 40, color: AppColors.sageGreen),
                  ),
                  const SizedBox(height: 12),
                  Text('Priya Sharma',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textDark,
                    )),
                  const SizedBox(height: 4),
                  Text('priya.sharma@email.com',
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
                  const SizedBox(height: 4),
                  Text('Delhi NCR',
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textLight)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Stats
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _StatCard(value: '5', label: 'Orders'),
                  const SizedBox(width: 12),
                  _StatCard(value: '3', label: 'Wishlist'),
                  const SizedBox(width: 12),
                  _StatCard(value: '4.9★', label: 'Avg Rating'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Menu items
            _buildMenuSection('Account', [
              _MenuItem(icon: Icons.person_outline, label: 'Edit Profile'),
              _MenuItem(icon: Icons.straighten_outlined, label: 'My Measurements'),
              _MenuItem(icon: Icons.location_on_outlined, label: 'Saved Addresses'),
            ]),
            _buildMenuSection('Orders & Support', [
              _MenuItem(icon: Icons.receipt_long_outlined, label: 'Order History'),
              _MenuItem(icon: Icons.refresh_outlined, label: 'Alteration Requests'),
              _MenuItem(icon: Icons.headset_mic_outlined, label: 'Customer Support'),
            ]),
            _buildMenuSection('Others', [
              _MenuItem(icon: Icons.info_outline, label: 'About Garudika'),
              _MenuItem(icon: Icons.share_outlined, label: 'Refer a Friend'),
              _MenuItem(icon: Icons.logout, label: 'Logout', isDestructive: true),
            ]),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(String title, List<_MenuItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Text(title, style: GoogleFonts.poppins(
            fontSize: 12, fontWeight: FontWeight.w600,
            color: AppColors.textLight, letterSpacing: 0.5,
          )),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8, offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: items.asMap().entries.map((e) {
              final i = e.key; final item = e.value;
              return Column(
                children: [
                  ListTile(
                    leading: Icon(item.icon,
                      size: 20,
                      color: item.isDestructive ? Colors.red.shade400 : AppColors.sageGreen,
                    ),
                    title: Text(item.label, style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: item.isDestructive ? Colors.red.shade400 : AppColors.textDark,
                    )),
                    trailing: item.isDestructive ? null : const Icon(
                      Icons.chevron_right, size: 18, color: AppColors.textLight,
                    ),
                    onTap: () {},
                  ),
                  if (i < items.length - 1)
                    Divider(height: 1, color: AppColors.divider, indent: 52),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04),
              blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.playfairDisplay(
              fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.darkGreen,
            )),
            const SizedBox(height: 2),
            Text(label, style: GoogleFonts.poppins(
              fontSize: 11, color: AppColors.textLight,
            )),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final bool isDestructive;
  const _MenuItem({required this.icon, required this.label, this.isDestructive = false});
}
