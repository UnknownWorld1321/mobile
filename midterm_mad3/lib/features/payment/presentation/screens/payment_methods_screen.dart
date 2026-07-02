import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/payment_method.dart';
import '../providers/payment_provider.dart';
import 'add_card_screen.dart';
import 'payment_success_screen.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});
  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<PaymentProvider>().loadMethods());
  }

  IconData _iconFor(PaymentType t) => switch (t) {
        PaymentType.paypal => Icons.paypal,
        PaymentType.applePay => Icons.apple,
        PaymentType.googlePay => Icons.g_mobiledata,
        _ => Icons.account_balance_wallet,
      };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PaymentProvider>();
    final wallet =
        provider.methods.where((m) => m.type == PaymentType.wallet).toList();
    final others = provider.methods
        .where((m) => m.type != PaymentType.wallet && m.type != PaymentType.card)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Methods'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: provider.loading && provider.methods.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('Wallet',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                ...wallet.map((m) => _MethodTile(
                      method: m,
                      icon: Icons.account_balance_wallet,
                      selected: provider.selected?.id == m.id,
                      onTap: () => context.read<PaymentProvider>().select(m),
                    )),
                const SizedBox(height: 20),
                const Text('Credit & Debit Card',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                ListTile(
                  tileColor: AppColors.surface,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  leading: const Icon(Icons.credit_card),
                  title: const Text('Add Card'),
                  trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AddCardScreen())),
                ),
                const SizedBox(height: 20),
                const Text('More Payment Options',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                ...others.map((m) => _MethodTile(
                      method: m,
                      icon: _iconFor(m.type),
                      selected: provider.selected?.id == m.id,
                      onTap: () => context.read<PaymentProvider>().select(m),
                    )),
              ],
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: provider.loading
              ? null
              : () async {
                  final ok = await context
                      .read<PaymentProvider>()
                      .confirmPayment('b_demo');
                  if (!context.mounted) return;
                  if (ok) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PaymentSuccessScreen()));
                  }
                },
          child: const Text('Confirm Payment'),
        ),
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final PaymentMethod method;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _MethodTile({
    required this.method,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent, width: 1.4),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(method.label),
        trailing: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: selected ? AppColors.primary : AppColors.textSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
