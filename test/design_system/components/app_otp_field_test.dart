import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_otp_field.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppOtpField', () {
    testWidgets('accepts 6 digits and invokes onCompleted', (tester) async {
      String? completedCode;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppOtpField(
              semanticsLabel: 'OTP code',
              onCompleted: (code) => completedCode = code,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), '482916');
      await tester.pump();

      expect(completedCode, '482916');
      expect(find.text('4'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('9'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('6'), findsOneWidget);
    });

    testWidgets('filters non-numeric input and renders errorText', (
      tester,
    ) async {
      String? completedCode;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppOtpField(
              semanticsLabel: 'OTP code',
              errorText: 'Incorrect code',
              onCompleted: (code) => completedCode = code,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), '12ab34');
      await tester.pump();

      expect(completedCode, isNull);
      expect(find.text('Incorrect code'), findsOneWidget);
    });
  });
}
