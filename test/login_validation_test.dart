import 'package:caffiora/screens/admin/admin_dashboard_screen.dart';
import 'package:caffiora/screens/admin/admin_login_screen.dart';
import 'package:caffiora/screens/customer/home_screen.dart';
import 'package:caffiora/screens/customer/login_screen.dart';
import 'package:caffiora/screens/staff/staff_dashboard_screen.dart';
import 'package:caffiora/screens/staff/staff_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('all login roles validate and navigate with demo credentials', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final loginCases = [
      (
        screen: const LoginScreen(),
        email: 'customer@caffiora.com',
        password: 'Customer@123',
        destination: HomeScreen,
      ),
      (
        screen: const StaffLoginScreen(),
        email: 'staff@caffiora.com',
        password: 'Staff@123',
        destination: StaffDashboardScreen,
      ),
      (
        screen: const AdminLoginScreen(),
        email: 'admin@caffiora.com',
        password: 'Admin@123',
        destination: AdminDashboardScreen,
      ),
    ];

    for (final loginCase in loginCases) {
      await tester.pumpWidget(
        MaterialApp(key: ValueKey(loginCase.email), home: loginCase.screen),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Login'));
      await tester.pump();
      expect(find.text('Email address is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'not-an-email');
      await tester.pump();
      expect(find.text('Enter a valid email address'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), loginCase.email);
      await tester.pump();
      expect(find.text('Enter a valid email address'), findsNothing);
      await tester.enterText(find.byType(TextField).at(1), 'wrong-password');
      await tester.pump();
      expect(find.text('Password is required'), findsNothing);

      await tester.tap(find.text('Login'));
      await tester.pump();
      expect(find.text('Invalid email or password'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(1), loginCase.password);
      await tester.pump();
      expect(find.text('Invalid email or password'), findsNothing);

      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate(
          (widget) => widget.runtimeType == loginCase.destination,
        ),
        findsOneWidget,
      );
    }
  });
}
