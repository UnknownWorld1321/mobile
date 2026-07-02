import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../payment/presentation/screens/payment_methods_screen.dart';
import '../providers/booking_provider.dart';

class VehicleDetailScreen extends StatelessWidget {
  const VehicleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final v = context.watch<BookingProvider>().selected;
    if (v == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: SafeArea(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 220,
                    width: double.infinity,
                    color: AppColors.primary,
                    alignment: Alignment.center,
                    child: const Text('insert image',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 12,
                    right: 12,
                    child: Row(children: [
                      CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.favorite, color: Colors.red)),
                      SizedBox(width: 8),
                      CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.share, color: AppColors.primary)),
                    ]),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(v.name,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold)),
                        Row(children: [
                          const Icon(Icons.star, color: AppColors.star, size: 18),
                          Text(' ${v.rating} (${(v.reviewCount / 1000).toStringAsFixed(1)}k)'),
                        ]),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                      Text(v.address, style: const TextStyle(color: AppColors.textSecondary)),
                    ]),
                  ],
                ),
              ),
              const TabBar(
                labelColor: AppColors.primary,
                indicatorColor: AppColors.primary,
                tabs: [Tab(text: 'About'), Tab(text: 'Reviews')],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About ${v.name}',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          Text(v.description,
                              style: const TextStyle(
                                  color: AppColors.textSecondary, height: 1.5)),
                        ],
                      ),
                    ),
                    const Center(child: Text('Reviews coming soon')),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.grey.shade200,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Price', style: TextStyle(color: AppColors.textSecondary)),
                        Text('₱ ${v.pricePerDay.toStringAsFixed(0)} /day',
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PaymentMethodsScreen()),
                      ),
                      style: ElevatedButton.styleFrom(minimumSize: const Size(150, 52)),
                      child: const Text('Book Now'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
