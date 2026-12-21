import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/app.dart';
import 'package:tudio_app/features/authentication/presentation/screens/phone_login_screen.dart';
import 'package:tudio_app/features/authentication/presentation/screens/splash_screen.dart';

void main() {
  testWidgets('TudioApp boots to SplashScreen then navigates to login', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TudioApp()));
    await tester.pump();
    await tester.pump();

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.bySemanticsLabel('Tudio'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.byType(PhoneLoginScreen), findsOneWidget);
  });
}
