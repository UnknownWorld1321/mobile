enum PaymentType { wallet, card, paypal, applePay, googlePay, cash }

class PaymentMethod {
  final String id;
  final PaymentType type;
  final String label;          // "Wallet", "Paypal", card last-4 etc.
  final String? cardHolderName;
  final String? cardLast4;
  final String? expiryDate;
  final bool isDefault;

  const PaymentMethod({
    required this.id,
    required this.type,
    required this.label,
    this.cardHolderName,
    this.cardLast4,
    this.expiryDate,
    this.isDefault = false,
  });
}
