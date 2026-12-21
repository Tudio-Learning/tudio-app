import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Display model for a subject card on the "06 · Subjects" screen.
@immutable
class SubjectItem {
  const SubjectItem({
    required this.id,
    required this.percent,
    required this.cardColor,
    required this.iconAsset,
    this.isMalayalamScript = false,
  });

  final String id;
  final int percent;
  final Color cardColor;
  final String iconAsset;
  final bool isMalayalamScript;

  String localizedTitle(AppLocalizations l10n) {
    switch (id) {
      case 'math':
        return l10n.homeSubjectMathTitle;
      case 'physics':
        return l10n.homeSubjectPhysicsTitle;
      case 'chemistry':
        return l10n.homeSubjectChemTitle;
      case 'biology':
        return l10n.homeSubjectBioTitle;
      case 'english':
        return l10n.subjectsEnglishTitle;
      case 'malayalam':
        return l10n.subjectsMalayalamTitle;
      default:
        return id;
    }
  }

  String localizedSubtitle(AppLocalizations l10n) {
    switch (id) {
      case 'math':
        return l10n.homeSubjectMathSubtitle;
      case 'physics':
        return l10n.homeSubjectPhysicsSubtitle;
      case 'chemistry':
        return l10n.homeSubjectChemSubtitle;
      case 'biology':
        return l10n.homeSubjectBioSubtitle;
      case 'english':
        return l10n.subjectsEnglishSubtitle;
      case 'malayalam':
        return l10n.subjectsMalayalamSubtitle;
      default:
        return '';
    }
  }
}

/// Static subject list matching Figma "06 · Subjects" (progress is static for now).
const List<SubjectItem> kSubjectsCatalog = [
  SubjectItem(
    id: 'math',
    percent: 72,
    cardColor: AppColors.subjectMathematics,
    iconAsset: 'assets/images/subjects/subject_math.png',
  ),
  SubjectItem(
    id: 'physics',
    percent: 54,
    cardColor: AppColors.subjectPhysics,
    iconAsset: 'assets/images/subjects/subject_physics.png',
  ),
  SubjectItem(
    id: 'chemistry',
    percent: 32,
    cardColor: AppColors.subjectChemistry,
    iconAsset: 'assets/images/subjects/subject_chemistry.png',
  ),
  SubjectItem(
    id: 'biology',
    percent: 40,
    cardColor: AppColors.subjectBiology,
    iconAsset: 'assets/images/subjects/subject_biology.png',
  ),
  SubjectItem(
    id: 'english',
    percent: 65,
    cardColor: AppColors.subjectLanguage,
    iconAsset: 'assets/images/subjects/subject_english.png',
  ),
  SubjectItem(
    id: 'malayalam',
    percent: 80,
    cardColor: AppColors.subjectMathematics,
    iconAsset: 'assets/images/subjects/subject_malayalam.png',
    isMalayalamScript: true,
  ),
];
