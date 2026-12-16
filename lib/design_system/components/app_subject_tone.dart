import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';

/// Semantic subject color tones mapped to [AppColors] subject tokens.
enum AppSubjectTone {
  mathematics,
  physics,
  chemistry,
  biology,
  language;

  Color get backgroundColor => switch (this) {
    AppSubjectTone.mathematics => AppColors.subjectMathematics,
    AppSubjectTone.physics => AppColors.subjectPhysics,
    AppSubjectTone.chemistry => AppColors.subjectChemistry,
    AppSubjectTone.biology => AppColors.subjectBiology,
    AppSubjectTone.language => AppColors.subjectLanguage,
  };
}
