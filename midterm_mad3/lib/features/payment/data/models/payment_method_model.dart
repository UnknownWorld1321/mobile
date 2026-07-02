import '../../domain/entities/payment_method.dart';

class PaymentMethodModel extends PaymentMethod {
  const PaymentMethodModel({
    required super.id,
    required super.type,
    required super.label,
    super.cardHolderName,
    super.cardLast4,
    super.expiryDate,
    super.isDefault,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'label': label,
        'cardHolderName': cardHolderName,
        'cardLast4': cardLast4,
        'expiryDate': expiryDate,
        'isDefault': isDefault,
      };
}
