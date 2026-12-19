import 'package:material_ui/material_ui.dart';

/// Bilingual UI localization foundation supporting English (`en`) and
/// Malayalam (`ml`).
///
/// Note: UI locale is independent of the student's selected chapter lesson
/// language and teacher voice.
class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = [Locale('en'), Locale('ml')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final result = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    assert(result != null, 'AppLocalizations not found in context');
    return result!;
  }

  bool get isMalayalam => locale.languageCode == 'ml';

  String get appTitle => 'Tudio';

  // Brand names are not translated; a Malayalam screen-reader label can be
  // added later if the lead approves one.
  String get splashWordmark => 'TUDIO';
  String get splashLockupSemantics => 'Tudio';

  // Phone login / Get started
  String get loginBrandLabel => 'Tudio';
  // TODO(l10n): confirm if a Malayalam board label is desired later.
  String get loginBoardLabel => 'KERALA SCERT';
  // TODO(l10n): needs Malayalam translation
  String get loginMobileLabel => 'Mobile number';
  // TODO(l10n): needs Malayalam translation
  String get loginMobileHelper =>
      'I’ll send a verification code to this number.';
  // Country/dial code is identical in en and ml.
  String get loginCountryCodeLabel => 'IN +91';
  // TODO(l10n): needs Malayalam translation
  String get loginCountrySemantics => 'Country code, India, +91';
  // TODO(l10n): needs Malayalam translation
  String get loginMobileSemantics => 'Mobile number input';
  // TODO(l10n): needs Malayalam translation
  String get loginContinue => 'Continue';
  // TODO(l10n): needs Malayalam translation
  String get loginTerms =>
      'By continuing, you agree to the Terms of Service and Privacy Policy.';

  // OTP Verification / Verify number
  // TODO(l10n): needs approved Malayalam copy
  String get otpAppBarTitle => 'Verification';
  // TODO(l10n): needs approved Malayalam copy
  String get otpBackSemantics => 'Back';
  // TODO(l10n): needs approved Malayalam copy
  String get otpHeading => 'Verify your number';
  // TODO(l10n): needs approved Malayalam copy
  String otpSubtitle(String formattedPhone) =>
      'Enter the 6-digit code sent to\n$formattedPhone.';
  // TODO(l10n): needs approved Malayalam copy
  String get otpFieldSemantics => '6-digit verification code';
  // TODO(l10n): needs approved Malayalam copy
  String get otpResend => 'Resend OTP';
  // TODO(l10n): needs approved Malayalam copy
  String get otpChangeNumber => 'Change number';
  // TODO(l10n): needs approved Malayalam copy
  String get otpVerifyButton => 'Verify';

  // Personal setup (03 · Personal setup)
  // TODO(l10n): needs Malayalam translation
  String get personalSetupAppBarTitle => 'Set up your profile';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupBackSemantics => 'Back';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupStepBadge => 'STEP 1 / 2';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupProgressSemantics => 'Step 1 of 2';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupHeading => 'Let’s get to know you!';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupSubtitle =>
      'Add your details to personalize your lessons.';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupNameTitle => 'Full name';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupNameHint => 'Enter your full name';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupNameHelper =>
      'Use the name you’d like to see on your profile.';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupNameSemantics => 'Full name';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupGenderTitle => 'Gender';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupGenderMale => 'Male';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupGenderFemale => 'Female';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupGenderOther => 'Other';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupAgeTitle => 'Age';
  // TODO(l10n): needs Malayalam translation
  String personalSetupAgeYears(int age) =>
      age == 1 ? '$age year' : '$age years';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupAgeMin => '11';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupAgeMax => '20';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupDistrictTitle => 'District (Kerala)';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupDistrictHint => 'Select your district';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupDistrictSemantics => 'District (Kerala)';
  // TODO(l10n): needs Malayalam translation
  String get personalSetupContinue => 'Continue';
  // TODO(l10n): needs Malayalam translation
  String districtLabel(String districtKey) => districtKey;

  // Academic setup (04 · Academic setup)
  // TODO(l10n): needs Malayalam translation
  String get academicSetupStepBadge => 'STEP 2 / 2';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupProgressSemantics => 'Step 2 of 2';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupHeroPill => 'YOUR CURRICULUM';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupHeroTitle => 'Choose your\nlearning path';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupHeroSubtitle => 'Personalize your study experience.';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupSyllabusHeading => 'Syllabus';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupSelectedOverline => 'SELECTED';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupKeralaTitle => 'Kerala State Syllabus';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupKeralaSubtitle =>
      'SCERT · English & Malayalam medium';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupTamilNaduTitle => 'Tamil Nadu State Board';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupTamilNaduSubtitle =>
      'Samacheer Kalvi · Tamil & English Medium';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupClassHeading => 'Select your class';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupClassOverline => 'CLASS';
  // TODO(l10n): needs Malayalam translation
  String get academicSetupStartLearning => 'Start learning';

  String get navHome => isMalayalam ? 'ഹോം' : 'Home';
  String get navLearn => isMalayalam ? 'പഠിക്കുക' : 'Learn';
  String get navTests => isMalayalam ? 'പരീക്ഷകൾ' : 'Tests';
  String get navExplore => isMalayalam ? 'അറിയുക' : 'Explore';
  String get navProfile => isMalayalam ? 'പ്രൊഫൈൽ' : 'Profile';

  String get retry => isMalayalam ? 'വീണ്ടും ശ്രമിക്കുക' : 'Retry';
  String get offlineBanner => isMalayalam
      ? 'നിങ്ങൾ ഓഫ്‌ലൈനിലാണ്. ഡൗൺലോഡ് ചെയ്തവ ലഭ്യമാണ്.'
      : 'You are offline. Downloaded content remains available.';
  String get unavailableInFeb => isMalayalam
      ? 'ഫെബ്രുവരി 2027 റിലീസിൽ ലഭ്യമല്ല'
      : 'Unavailable in February 2027';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'en' || locale.languageCode == 'ml';

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
