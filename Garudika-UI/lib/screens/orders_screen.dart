import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

enum OrderStatus { confirmed, cutting, stitching, qualityCheck, delivered }

class OrderItem {
  final String id;
  final String name;
  final String fabric;
  final double price;
  final String date;
  final OrderStatus status;
  final String imageUrl;

  const OrderItem({
    required this.id, required this.name, required this.fabric,
    required this.price, required this.date, required this.status,
    required this.imageUrl,
  });

  static List<OrderItem> get sampleOrders => [
    const OrderItem(
      id: 'GKD12345', name: 'Custom Anarkali Suit', fabric: 'Peach | Georgette',
      price: 4250, date: '12 May 2024', status: OrderStatus.stitching,
      imageUrl: '',
    ),
    const OrderItem(
      id: 'GKD12344', name: 'Sage Green Lehenga', fabric: 'Silk | With Dupatta',
      price: 8450, date: '05 May 2024', status: OrderStatus.delivered,
      imageUrl: '',
    ),
    const OrderItem(
      id: 'GKD12340', name: 'Ivory Embroidered Suit', fabric: 'Cotton Silk',
      price: 3450, date: '28 Apr 2024', status: OrderStatus.confirmed,
      imageUrl: '',
    ),
  ];
}

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final List<String> _tabs = ['All', 'In Progress', 'Completed', 'Cancelled'];
  String _selectedTab = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text('My Orders', style: GoogleFonts.playfairDisplay(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark,
        )),
        backgroundColor: AppColors.cream,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Tab row
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _tabs.length,
              itemBuilder: (ctx, i) {
                final isSelected = _selectedTab == _tabs[i];
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = _tabs[i]),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.darkGreen : AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? AppColors.darkGreen : AppColors.divider,
                      ),
                    ),
                    child: Text(_tabs[i], style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isSelected ? AppColors.white : AppColors.textMedium,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    )),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          // Order list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: OrderItem.sampleOrders.length,
              itemBuilder: (ctx, i) => _OrderCard(order: OrderItem.sampleOrders[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderItem order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8, offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order ID: ${order.id}',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                Text(order.date,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
              ],
            ),
            const SizedBox(height: 10),
            // Order info row
            Row(
              children: [
                // Image placeholder
                Container(
                  width: 70, height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.checkroom_outlined, size: 28,
                        color: AppColors.sageGreen.withOpacity(0.6)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _StatusBadge(status: order.status),
                      const SizedBox(height: 6),
                      Text(order.name,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textDark,
                        )),
                      const SizedBox(height: 2),
                      Text(order.fabric,
                        style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textLight)),
                      const SizedBox(height: 6),
                      Text('₹${order.price.toInt()}',
                        style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.darkGreen,
                        )),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Progress tracker
            _ProgressTracker(status: order.status),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final OrderStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg; Color textColor; String label;
    switch (status) {
      case OrderStatus.delivered:
        bg = AppColors.success.withOpacity(0.15); textColor = AppColors.success;
        label = 'Delivered'; break;
      case OrderStatus.stitching:
      case OrderStatus.cutting:
      case OrderStatus.qualityCheck:
        bg = AppColors.inProgress.withOpacity(0.15); textColor = AppColors.inProgress;
        label = 'In Progress'; break;
      case OrderStatus.confirmed:
        bg = AppColors.sageGreen.withOpacity(0.15); textColor = AppColors.sageGreen;
        label = 'Confirmed'; break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg, borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: GoogleFonts.poppins(
        fontSize: 11, color: textColor, fontWeight: FontWeight.w600,
      )),
    );
  }
}

class _ProgressTracker extends StatelessWidget {
  final OrderStatus status;
  const _ProgressTracker({required this.status});

  static const _steps = ['Confirmed', 'Cutting', 'Stitching', 'Quality\nCheck', 'Delivered'];
  static const _statusMap = {
    OrderStatus.confirmed: 0,
    OrderStatus.cutting: 1,
    OrderStatus.stitching: 2,
    OrderStatus.qualityCheck: 3,
    OrderStatus.delivered: 4,
  };

  @override
  Widget build(BuildContext context) {
    final current = _statusMap[status] ?? 0;
    return Row(
      children: List.generate(_steps.length, (i) {
        final isDone = i <= current;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 22, height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDone ? AppColors.darkGreen : AppColors.divider,
                      border: i == current
                          ? Border.all(color: AppColors.gold, width: 2)
                          : null,
                    ),
                    child: Center(
                      child: isDone
                          ? const Icon(Icons.check, size: 12, color: Colors.white)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(_steps[i], textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: isDone ? AppColors.darkGreen : AppColors.textLight,
                      fontWeight: isDone ? FontWeight.w600 : FontWeight.w400,
                    )),
                ],
              ),
              if (i < _steps.length - 1)
                Expanded(
                  child: Container(
                    height: 1.5, margin: const EdgeInsets.only(bottom: 20),
                    color: i < current ? AppColors.darkGreen : AppColors.divider,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
