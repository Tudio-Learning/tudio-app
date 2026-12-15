import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/app_gradients.dart';
import 'package:tudio_app/design_system/tokens/color_palette.dart';

void main() {
  group('ColorPalette and AppColors', () {
    test('key semantic roles match expected hex values', () {
      expect(AppColors.actionPrimary, const Color(0xFF102450));
      expect(AppColors.actionAccent, const Color(0xFF245BF5));
      expect(AppColors.surfaceCanvas, const Color(0xFFF8FAFE));
    });

    test('semantic roles reference their ColorPalette source', () {
      expect(AppColors.surfaceCanvas, ColorPalette.neutral025);
      expect(AppColors.surfaceCard, ColorPalette.neutral000);
      expect(AppColors.surfaceRaisedTint, ColorPalette.blue050);
      expect(AppColors.surfaceInfo, ColorPalette.neutral050);

      expect(AppColors.textPrimary, ColorPalette.neutral900);
      expect(AppColors.textSecondary, ColorPalette.neutral600);
      expect(AppColors.textBrand, ColorPalette.blue900);
      expect(AppColors.textOnAction, ColorPalette.neutral000);
      expect(AppColors.textQuiet, ColorPalette.neutral500);

      expect(AppColors.actionPrimary, ColorPalette.blue900);
      expect(AppColors.actionAccent, ColorPalette.blue600);
      expect(AppColors.actionPressed, ColorPalette.blue700);
      expect(AppColors.actionSubtle, ColorPalette.blue100);
      expect(AppColors.actionSelected, ColorPalette.blue150);

      expect(AppColors.borderDefault, ColorPalette.neutral100);
      expect(AppColors.borderFocus, ColorPalette.blue600);
      expect(AppColors.borderStrong, ColorPalette.blue400);
      expect(AppColors.progressTrack, ColorPalette.blue300);

      expect(AppColors.successSurface, ColorPalette.green100);
      expect(AppColors.successInk, ColorPalette.green800);
      expect(AppColors.successBorder, ColorPalette.green400);
      expect(AppColors.errorSurface, ColorPalette.red100);
      expect(AppColors.errorInk, ColorPalette.red700);
      expect(AppColors.errorBorder, ColorPalette.red400);
      expect(AppColors.cautionInk, ColorPalette.orange800);

      expect(AppColors.subjectMathematics, ColorPalette.blue150);
      expect(AppColors.subjectPhysics, ColorPalette.lime200);
      expect(AppColors.subjectChemistry, ColorPalette.violet100);
      expect(AppColors.subjectBiology, ColorPalette.green100);
      expect(AppColors.subjectLanguage, ColorPalette.peach100);

      expect(AppColors.resultCorrect, ColorPalette.green050);
      expect(AppColors.resultIncorrect, ColorPalette.peach150);
    });

    test('brandLaunch gradient uses blue600 to blue700', () {
      expect(AppGradients.brandLaunch.colors, const [
        ColorPalette.blue600,
        ColorPalette.blue700,
      ]);
      expect(AppGradients.brandLaunch.begin, Alignment.topCenter);
      expect(AppGradients.brandLaunch.end, Alignment.bottomCenter);
    });
  });
}
