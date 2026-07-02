import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Reusable "label above a rounded input" pattern seen on every auth screen.
class LabeledField extends StatelessWidget {
  final String label;
  final String? hint;
  final bool obscure;
  final Widget? suffix;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const LabeledField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.obscure = false,
    this.suffix,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          decoration: InputDecoration(hintText: hint, suffixIcon: suffix),
        ),
        const SizedBox(height: 18),
      ],
    );
  }
}
