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
