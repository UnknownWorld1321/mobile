import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/payment_provider.dart';

class EReceiptScreen extends StatelessWidget {
  const EReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = context.watch<PaymentProvider>().receipt;
    if (r == null) {
      return const Scaffold(body: Center(child: Text('No receipt available')));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Receipt'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Simple faux barcode
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              40,
              (i) => Container(
                width: i.isEven ? 2 : 4,
                height: 50,
                margin: const EdgeInsets.symmetric(horizontal: 1),
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Container(
                    width: 56,
                    height: 56,
                    color: AppColors.primary,
                    alignment: Alignment.center,
                    child: const Text('img',
                        style: TextStyle(color: Colors.white, fontSize: 10))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.vehicleName,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(r.vehicleAddress,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      Row(children: [
                        const Icon(Icons.star, size: 14, color: AppColors.star),
                        Text(' ${r.vehicleRating} (5.4k)',
                            style: const TextStyle(fontSize: 12)),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Booking Details',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _row('Booking ID', r.bookingId, 'Booking ID', '#asdqwe123'),
          _row('Phone', r.phone, 'Promo Code', r.promoCode),
          _row('Payment Method', r.paymentMethodLabel, 'Transaction ID',
              r.transactionId),
          _row('Pickup Date',
              '${r.pickupDate.day} May ${r.pickupDate.year}', '', ''),
          const Divider(height: 32),
          _amount('Sub-Total', r.subTotal),
          _amount('Tax', r.tax),
          _amount('Discount', -r.discount),
          const Divider(height: 24),
          _amount('Total', r.total, bold: true),
        ],
      ),
    );
  }

  Widget _row(String l1, String v1, String l2, String v2) {
    Widget cell(String label, String value) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        );
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(children: [cell(l1, v1), if (l2.isNotEmpty) cell(l2, v2)]),
    );
  }

  Widget _amount(String label, double value, {bool bold = false}) {
    final style = TextStyle(
        fontWeight: bold ? FontWeight.bold : FontWeight.normal, fontSize: 15);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('₱ ${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
