// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:midterm_mad3/features/auth/presentation/providers/auth_provider.dart';
// import 'package:midterm_mad3/features/auth/presentation/screens/sign_in_screen.dart';
// import 'package:provider/provider.dart';

// // import 'package:rental_app/repositories/auth_repository.dart';
// // import 'package:rental_app/view_models/auth_view_model.dart';
// // import 'package:rental_app/views/auth/sign_in_view.dart';

// void main() {
//   Widget createSignInScreen() {
//     return ChangeNotifierProvider(
//       create: (_) => AuthProvider(), // AuthRepositoryImpl()
//       child: const MaterialApp(home: SignInScreen()),
//     );
//   }

//   group('SignInView widget tests', () {
//     testWidgets('shows Login button, Email field and Password field', (
//       WidgetTester tester,
//     ) async {
//       // Build the screen.
//       await tester.pumpWidget(createSignInScreen());

//       expect(find.widgetWithText(ElevatedButton, 'Sign In'), findsOneWidget);

//       expect(find.text('Email'), findsOneWidget);

//       expect(find.text('Password'), findsOneWidget);

//       expect(find.byType(TextField), findsNWidgets(2));
//     });

//     testWidgets('can enter email, enter password and press login', (
//       WidgetTester tester,
//     ) async {
//       await tester.pumpWidget(createSignInScreen());

//       final emailField = find.byType(TextField).at(0);
//       final passwordField = find.byType(TextField).at(1);

//       await tester.enterText(emailField, 'test@email.com');

//       await tester.enterText(passwordField, '123');

//       expect(find.text('test@email.com'), findsOneWidget);

//       await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
//       await tester.pump(); // let the button's code run
//       await tester.pump(const Duration(milliseconds: 500)); // show the message

//       expect(
//         find.text('Password must be at least 6 characters'),
//         findsOneWidget,
//       );
//     });
//   });
// }
