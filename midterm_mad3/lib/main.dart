import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

// Auth
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/complete_profile_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/domain/usecases/reset_password_usecase.dart';
import 'features/auth/domain/usecases/sign_in_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/screens/sign_in_screen.dart';

// Booking
import 'features/booking/data/datasources/booking_remote_datasource.dart';
import 'features/booking/data/repositories/booking_repository_impl.dart';
import 'features/booking/domain/repositories/booking_repository.dart';
import 'features/booking/domain/usecases/create_booking_usecase.dart';
import 'features/booking/domain/usecases/get_vehicle_detail_usecase.dart';
import 'features/booking/domain/usecases/get_vehicles_usecase.dart';
import 'features/booking/presentation/providers/booking_provider.dart';
import 'features/booking/presentation/screens/main_booking_screen.dart';

// Payment
import 'features/payment/data/datasources/payment_remote_datasource.dart';
import 'features/payment/data/repositories/payment_repository_impl.dart';
import 'features/payment/domain/repositories/payment_repository.dart';
import 'features/payment/domain/usecases/add_card_usecase.dart';
import 'features/payment/domain/usecases/get_payment_methods_usecase.dart';
import 'features/payment/domain/usecases/process_payment_usecase.dart';
import 'features/payment/presentation/providers/payment_provider.dart';

void main() {
  // ---- Composition root -------------------------------------------------
  // This is the ONE place that knows the concrete implementations. Everything
  // else depends only on interfaces. To switch to Firebase later, you swap the
  // three datasources here and nothing above them changes.

  // Data sources (mock / in-memory for now)
  final authDataSource = InMemoryAuthDataSource();
  final bookingDataSource = InMemoryBookingDataSource();
  final paymentDataSource = InMemoryPaymentDataSource();

  // Repositories (data layer implements domain contracts)
  final AuthRepository authRepo = AuthRepositoryImpl(authDataSource);
  final BookingRepository bookingRepo = BookingRepositoryImpl(bookingDataSource);
  final PaymentRepository paymentRepo = PaymentRepositoryImpl(paymentDataSource);

  runApp(RentalApp(
    authRepo: authRepo,
    bookingRepo: bookingRepo,
    paymentRepo: paymentRepo,
  ));
}

class RentalApp extends StatelessWidget {
  final AuthRepository authRepo;
  final BookingRepository bookingRepo;
  final PaymentRepository paymentRepo;

  const RentalApp({
    super.key,
    required this.authRepo,
    required this.bookingRepo,
    required this.paymentRepo,
  });

  @override
  Widget build(BuildContext context) {
    // MultiProvider registers one ChangeNotifier per feature. Each provider is
    // built from use cases, which are built from the repositories above.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            signIn: SignInUseCase(authRepo),
            register: RegisterUseCase(authRepo),
            completeProfile: CompleteProfileUseCase(authRepo),
            resetPassword: ResetPasswordUseCase(authRepo),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BookingProvider(
            getVehicles: GetVehiclesUseCase(bookingRepo),
            getDetail: GetVehicleDetailUseCase(bookingRepo),
            createBooking: CreateBookingUseCase(bookingRepo),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => PaymentProvider(
            getMethods: GetPaymentMethodsUseCase(paymentRepo),
            addCard: AddCardUseCase(paymentRepo),
            processPayment: ProcessPaymentUseCase(paymentRepo),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Rental App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: '/',
        routes: {
          '/': (_) => const SignInScreen(),
          '/booking': (_) => const MainBookingScreen(),
        },
      ),
    );
  }
}
