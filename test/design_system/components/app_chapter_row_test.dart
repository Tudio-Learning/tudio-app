import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_chapter_row.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppChapterRow', () {
    testWidgets('renders notStarted with chevron and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppChapterRow(
              icon: const Icon(Icons.headphones),
              title: 'Chapter 1',
              metaLabel: '12 min audio',
              status: AppChapterStatus.notStarted,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Chapter 1'), findsOneWidget);
      expect(find.text('12 min audio'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);

      await tester.tap(find.byType(AppChapterRow));
      expect(tapped, isTrue);
    });

    testWidgets('renders inProgress and completed status pills', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Column(
              children: [
                AppChapterRow(
                  icon: const Icon(Icons.headphones),
                  title: 'Chapter 2',
                  metaLabel: '8 min left',
                  status: AppChapterStatus.inProgress,
                  statusLabel: 'In progress',
                  onTap: () {},
                ),
                AppChapterRow(
                  icon: const Icon(Icons.headphones),
                  title: 'Chapter 3',
                  metaLabel: '15 min audio',
                  status: AppChapterStatus.completed,
                  statusLabel: 'Completed',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('In progress'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsNothing);

      final pills = tester
          .widgetList<DecoratedBox>(find.byType(DecoratedBox))
          .where((box) => box.decoration is BoxDecoration)
          .map((box) => (box.decoration as BoxDecoration).color)
          .toList();
      expect(pills, contains(AppColors.actionSubtle));
      expect(pills, contains(AppColors.successSurface));
    });
  });
}
