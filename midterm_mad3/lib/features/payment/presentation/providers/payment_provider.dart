import 'package:flutter/foundation.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/entities/receipt.dart';
import '../../domain/usecases/add_card_usecase.dart';
import '../../domain/usecases/get_payment_methods_usecase.dart';
import '../../domain/usecases/process_payment_usecase.dart';

class PaymentProvider extends ChangeNotifier {
  final GetPaymentMethodsUseCase _getMethods;
  final AddCardUseCase _addCard;
  final ProcessPaymentUseCase _processPayment;

  PaymentProvider({
    required GetPaymentMethodsUseCase getMethods,
    required AddCardUseCase addCard,
    required ProcessPaymentUseCase processPayment,
  })  : _getMethods = getMethods,
        _addCard = addCard,
        _processPayment = processPayment;

  List<PaymentMethod> _methods = [];
  PaymentMethod? _selected;
  Receipt? _receipt;
  bool _loading = false;
  String? _error;

  List<PaymentMethod> get methods => _methods;
  PaymentMethod? get selected => _selected;
  Receipt? get receipt => _receipt;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> loadMethods() async {
    _loading = true;
    notifyListeners();
    final result = await _getMethods();
    result.when(
      success: (m) {
        _methods = m;
        _selected = m.isNotEmpty ? m.first : null;
      },
      failure: (f) => _error = f.message,
    );
    _loading = false;
    notifyListeners();
  }

  void select(PaymentMethod method) {
    _selected = method;
    notifyListeners();
  }

  Future<bool> addCard({
    required String holder,
    required String number,
    required String expiry,
    required String cvv,
    required bool save,
  }) async {
    _loading = true;
    notifyListeners();
    final result = await _addCard(
        holderName: holder, cardNumber: number, expiry: expiry, cvv: cvv, save: save);
    _loading = false;
    return result.when(
      success: (m) {
        _selected = m;
        if (save && !_methods.contains(m)) _methods.add(m);
        notifyListeners();
        return true;
      },
      failure: (f) {
        _error = f.message;
        notifyListeners();
        return false;
      },
    );
  }

  Future<bool> confirmPayment(String bookingId) async {
    _loading = true;
    notifyListeners();
    final result = await _processPayment(
      bookingId: bookingId,
      type: _selected?.type ?? PaymentType.wallet,
    );
    _loading = false;
    return result.when(
      success: (r) {
        _receipt = r;
        notifyListeners();
        return true;
      },
      failure: (f) {
        _error = f.message;
        notifyListeners();
        return false;
      },
    );
  }
}
