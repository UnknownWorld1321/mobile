import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/payment_provider.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});
  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _holder = TextEditingController(text: 'Jennifer Aaker');
  final _number = TextEditingController(text: '4716 9627 1635 8047');
  final _expiry = TextEditingController(text: '02/30');
  final _cvv = TextEditingController();
  bool _save = true;

  @override
  void dispose() {
    for (final c in [_holder, _number, _expiry, _cvv]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<PaymentProvider>().loading;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Card'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CardPreview(
            holder: _holder.text,
            number: _number.text,
            expiry: _expiry.text,
          ),
          const SizedBox(height: 24),
          _field('Card Holder Name', _holder),
          _field('Card Number', _number, keyboard: TextInputType.number,
              onChanged: (_) => setState(() {})),
          Row(
            children: [
              Expanded(child: _field('Expiry Date', _expiry)),
              const SizedBox(width: 16),
              Expanded(
                  child: _field('CVV', _cvv,
                      hint: '000', keyboard: TextInputType.number)),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: _save,
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _save = v ?? false),
              ),
              const Text('Save Card'),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: loading
              ? null
              : () async {
                  final ok = await context.read<PaymentProvider>().addCard(
                        holder: _holder.text,
                        number: _number.text,
                        expiry: _expiry.text,
                        cvv: _cvv.text,
                        save: _save,
                      );
                  if (!context.mounted) return;
                  final p = context.read<PaymentProvider>();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(ok ? 'Card added' : (p.error ?? 'Failed'))));
                  if (ok) Navigator.pop(context);
                },
          child: loading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text('Add Card'),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController c,
      {String? hint,
      TextInputType keyboard = TextInputType.text,
      ValueChanged<String>? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        const SizedBox(height: 6),
        TextField(
            controller: c,
            keyboardType: keyboard,
            onChanged: onChanged,
            decoration: InputDecoration(hintText: hint)),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _CardPreview extends StatelessWidget {
  final String holder, number, expiry;
  const _CardPreview(
      {required this.holder, required this.number, required this.expiry});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF5B8CFF)]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(
            alignment: Alignment.topRight,
            child: Text('VISA',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20)),
          ),
          const Spacer(),
          Text(number,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Card holder name',
                      style: TextStyle(color: Colors.white70, fontSize: 11)),
                  Text(holder,
                      style: const TextStyle(color: Colors.white, fontSize: 14)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Expiry date',
                      style: TextStyle(color: Colors.white70, fontSize: 11)),
                  Text(expiry,
                      style: const TextStyle(color: Colors.white, fontSize: 14)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
