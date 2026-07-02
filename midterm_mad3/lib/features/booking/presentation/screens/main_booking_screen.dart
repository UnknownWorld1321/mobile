import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/booking_provider.dart';
import 'vehicle_detail_screen.dart';

class MainBookingScreen extends StatefulWidget {
  const MainBookingScreen({super.key});
  @override
  State<MainBookingScreen> createState() => _MainBookingScreenState();
}

class _MainBookingScreenState extends State<MainBookingScreen> {
  @override
  void initState() {
    super.initState();
    // Kick off the load after first frame so the Provider is available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingProvider>().loadVehicles();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookingProvider>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                          radius: 20, backgroundColor: Colors.white30),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Location',
                                style: TextStyle(color: Colors.white70, fontSize: 12)),
                            Text('Cebu City, Philippines',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.notifications_none,
                            color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Rent a vehicle',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _fakeInput(Icons.location_on_outlined, 'Pin Location'),
                        const SizedBox(height: 10),
                        _fakeInput(Icons.calendar_today_outlined, 'Check Calendar'),
                        const SizedBox(height: 12),
                        ElevatedButton(
                            onPressed: () {}, child: const Text('Book')),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: provider.state == ViewState.loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: provider.vehicles.length,
                      itemBuilder: (context, i) {
                        final v = provider.vehicles[i];
                        return _VehicleCard(
                          name: v.name,
                          address: v.address,
                          rating: v.rating,
                          price: v.pricePerDay,
                          onRent: () {
                            context.read<BookingProvider>().selectVehicle(v.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const VehicleDetailScreen()),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primary,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _fakeInput(IconData icon, String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
            color: AppColors.surface, borderRadius: BorderRadius.circular(10)),
        child: Row(children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        ]),
      );
}

class _VehicleCard extends StatelessWidget {
  final String name, address;
  final double rating, price;
  final VoidCallback onRent;
  const _VehicleCard({
    required this.name,
    required this.address,
    required this.rating,
    required this.price,
    required this.onRent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
          color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Container(
            height: 140,
            alignment: Alignment.center,
            child: const Text('insert image',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(12))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Row(children: [
                      const Icon(Icons.star, color: AppColors.star, size: 16),
                      Text(' $rating'),
                    ]),
                  ],
                ),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on, size: 14, color: AppColors.textSecondary),
                  Expanded(child: Text(address, style: const TextStyle(fontSize: 12))),
                ]),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('₱${price.toStringAsFixed(0)} /day',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    ElevatedButton(
                      onPressed: onRent,
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size(90, 40)),
                      child: const Text('Rent'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
