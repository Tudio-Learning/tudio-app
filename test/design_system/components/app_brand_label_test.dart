import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_brand_label.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppBrandLabel', () {
    testWidgets('renders label inside surfaceCard pill', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: AppBrandLabel(label: 'Tudio')),
        ),
      );

      expect(find.text('Tudio'), findsOneWidget);
      final pill = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      expect((pill.decoration as BoxDecoration).color, AppColors.surfaceCard);
    });
  });
}
