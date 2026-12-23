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
  // TODO(l10n): needs Malayalam translation
  String get navGk => 'GK';
  // TODO(l10n): needs Malayalam translation
  String get navRevise => 'Revise';
  // TODO(l10n): needs Malayalam translation
  String get navDockSemantics => 'Primary navigation';

  // Home dashboard (05 · Home)
  // TODO(l10n): needs Malayalam translation
  String get homeNotificationsSemantics => 'Notifications';
  // TODO(l10n): needs Malayalam translation
  String get homeProfileSemantics => 'Profile';
  // TODO(l10n): needs Malayalam translation
  String get homeSearchHint => 'Search subjects, chapters or lessons';
  // TODO(l10n): needs Malayalam translation
  String get homeHeroPill => 'YOUR STUDY SPACE';
  // TODO(l10n): needs Malayalam translation
  String get homeHeroTitle => 'Hi, Student!';
  // TODO(l10n): needs Malayalam translation
  String get homeHeroSubtitle => 'Ready to learn something new today?';
  // TODO(l10n): needs Malayalam translation
  String get homeHeroAction => 'Daily GK challenge';
  // TODO(l10n): needs Malayalam translation
  String get homeDailyCaption => 'A little knowledge every day';
  // TODO(l10n): needs Malayalam translation
  String get homeContinueOverline => 'CONTINUE LEARNING';
  // TODO(l10n): needs Malayalam translation
  String get homeContinueResume => 'Resume';
  // TODO(l10n): needs Malayalam translation
  String get homeExploreSubjects => 'Explore subjects';
  // TODO(l10n): needs Malayalam translation
  String get homeViewAll => 'View all';
  // TODO(l10n): needs Malayalam translation
  String get homeDefaultStudentName => 'Ananya Krishnan';
  // TODO(l10n): needs Malayalam translation
  String get homeDefaultClassLine => 'Class 10 · Kerala SCERT';
  // TODO(l10n): needs Malayalam translation
  String get homeDefaultContinueTitle => 'Magnetic Effect of Current';
  // TODO(l10n): needs Malayalam translation
  String get homeDefaultContinueMeta => 'Physics · Meera Teacher · Voice 1';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectMathTitle => 'Mathematics';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectMathSubtitle => 'Algebra & Geometry';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectPhysicsTitle => 'Physics';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectPhysicsSubtitle => 'Waves & Optics';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectChemTitle => 'Chemistry';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectChemSubtitle => 'Periodic Table & Mole';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectBioTitle => 'Biology';
  // TODO(l10n): needs Malayalam translation
  String get homeSubjectBioSubtitle => 'Genetics & Cells';
  // TODO(l10n): needs Malayalam translation
  String get homeLoadError => 'Unable to load home summary.';

  // Subjects screen (06 · Subjects)
  // TODO(l10n): needs Malayalam translation
  String get subjectsAppBarTitle => 'Subject library';
  // TODO(l10n): needs Malayalam translation
  String get subjectsBackSemantics => 'Back';
  // TODO(l10n): needs Malayalam translation
  String get subjectsClassBadge => 'CLASS 10';
  // TODO(l10n): needs Malayalam translation
  String get subjectsOverline => 'KERALA STATE SYLLABUS';
  // TODO(l10n): needs Malayalam translation
  String get subjectsHeading => 'Explore subjects';
  // TODO(l10n): needs Malayalam translation
  String get subjectsSubtitle => 'Choose a subject to keep learning.';
  // TODO(l10n): needs Malayalam translation
  String get subjectsSearchHint => 'Filter subjects...';
  // TODO(l10n): needs Malayalam translation
  String get subjectsSearchSemantics => 'Filter subjects';
  // TODO(l10n): needs Malayalam translation
  String get subjectsEnglishTitle => 'English';
  // TODO(l10n): needs Malayalam translation
  String get subjectsEnglishSubtitle => 'Prose, Poetry & Grammar';
  String get subjectsMalayalamTitle => 'മലയാളം';
  // TODO(l10n): needs Malayalam translation
  String get subjectsMalayalamSubtitle => 'Malayalam Literature';

  // Subject detail screen (07 · Physics chapters template)
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailBackTitle => 'Subjects';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailClassBadge => 'CLASS 10 · SCERT';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailHeroPill => 'SUBJECT OVERVIEW';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailSyllabusName => 'Kerala SCERT';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailOverallProgress => 'Overall progress';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailTabChapters => 'Chapters';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailTabRevision => 'Revision';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailStatusCompleted => 'Completed';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailStatusInProgress => 'In progress';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailStatusNotStarted => 'Not started';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailPillDone => 'Done';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailPillResume => 'Resume';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailMockTestsTitle => 'Chapter mock tests';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailContinueChapter => 'Continue chapter';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailChaptersSubline(int count) =>
      '$count chapters · $subjectDetailSyllabusName';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailMockTestsSubtitle(int count) =>
      '$count SCERT practice tests available';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailVoicesLabel(int count) => '$count audio voices';

  // Subject detail — Revision tab
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailRevisionQuickTitle => 'Quick Revision';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailRevisionQuickSubtitle(int count, String subject) =>
      '$count complete $subject revision video';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailRevisionNotesTitle => 'Study Notes';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailRevisionNotesSubtitle(String subject) =>
      'Complete $subject notes';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailRevisionMockTitle => 'Mock Tests';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailRevisionMockSubtitle(int count) =>
      '$count full-subject tests';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailRevisionQuestionsTitle => 'Important Questions';
  // TODO(l10n): needs Malayalam translation
  String subjectDetailRevisionQuestionsSubtitle(String subject) =>
      'Exam-focused $subject questions';
  // TODO(l10n): needs Malayalam translation
  String get subjectDetailStartRevision => 'Start Revision';

  // Choose a voice screen (08 · Choose a voice)
  // TODO(l10n): needs Malayalam translation
  String chooseVoiceChapterBadge(int number) => 'CHAPTER $number';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceHeading => 'Choose your\nlearning voice';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceSubtitle =>
      'Select a teacher and language for this chapter.';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceLanguageMalayalam => 'Malayalam';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceLanguageEnglish => 'English';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoicePlay => 'Play';
  // TODO(l10n): needs Malayalam translation
  String chooseVoicePlaySemantics(String teacherName) =>
      'Preview $teacherName voice';
  // TODO(l10n): needs Malayalam translation
  String chooseVoiceSelectedSemantics(String teacherName, String meta) =>
      'Selected voice: $teacherName, $meta';
  // TODO(l10n): needs Malayalam translation
  String chooseVoiceMeta(String duration, String style) => '$duration · $style';
  // TODO(l10n): needs Malayalam translation
  String chooseVoiceContinueWith(String shortName) =>
      'Continue with $shortName';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceStyleClearAndCalm => 'Clear & calm';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceStyleStoryLed => 'Story-led';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceStyleExamFocus => 'Exam focus';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceStyleDeepConcepts => 'Deep concepts';
  // TODO(l10n): needs Malayalam translation
  String get chooseVoiceStyleQuickRecap => 'Quick recap';

  // Audio player screen (10 · Audio player)
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerNowPlaying => 'Now playing';
  // TODO(l10n): needs Malayalam translation
  String audioPlayerSubjectPill(String subject, String classLabel) =>
      '${subject.toUpperCase()} · ${classLabel.toUpperCase()}';
  // TODO(l10n): needs Malayalam translation
  String audioPlayerTeacherLine(String teacherName, int voiceNumber) =>
      '$teacherName · Voice $voiceNumber';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerNotesTitle => 'Chapter notes';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerNotesSubtitle => 'Read or download for offline study';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerMockTest => 'Mock Test';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerPlay => 'Play';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerPause => 'Pause';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerPrevious => 'Previous';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerNext => 'Next';
  // TODO(l10n): needs Malayalam translation
  String get audioPlayerDownload => 'Download';
  // TODO(l10n): needs Malayalam translation
  String audioPlayerSpeedSemantics(String label) => 'Playback speed $label';
  // TODO(l10n): needs Malayalam translation
  String audioPlayerWaveformSemantics(String current, String total) =>
      '$current of $total';

  // Notifications screen (17 · Notifications)
  // TODO(l10n): needs Malayalam translation
  String get notificationsBarTitle => 'My updates';
  // TODO(l10n): needs Malayalam translation
  String notificationsNewBadge(int count) => '$count NEW';
  // TODO(l10n): needs Malayalam translation
  String get notificationsHeading => 'Notifications';
  // TODO(l10n): needs Malayalam translation
  String get notificationsSubtitle => 'Lesson, practice and app updates.';
  // TODO(l10n): needs Malayalam translation
  String get notificationsSectionToday => 'Today';
  // TODO(l10n): needs Malayalam translation
  String get notificationsSectionEarlier => 'Earlier';
  // TODO(l10n): needs Malayalam translation
  String get notificationsMarkAllRead => 'Mark all as read';
  // TODO(l10n): needs Malayalam translation
  String get notificationsUnreadLabel => 'Unread';
  // TODO(l10n): needs Malayalam translation
  String get notificationsEmptyTitle => 'No updates yet';
  // TODO(l10n): needs Malayalam translation
  String get notificationsEmptyBody =>
      'Lesson, practice and app updates will appear here.';

  // Mock test screen (11 · Mock test)
  // TODO(l10n): needs Malayalam translation
  String get mockTestBarTitle => 'Mock test';
  // TODO(l10n): needs Malayalam translation
  String get mockTestBackSemantics => 'Back';
  // TODO(l10n): needs Malayalam translation
  String mockTestPointsSemantics(int points) => '$points points';
  // TODO(l10n): needs Malayalam translation
  String get mockTestHeroTitle => 'Let’s practice!';
  // TODO(l10n): needs Malayalam translation
  String mockTestHeroSubline(String syllabusLabel, int chapterNumber) =>
      '$syllabusLabel · Chapter $chapterNumber';
  // TODO(l10n): needs Malayalam translation
  String mockTestQuestionCounter(int current, int total) =>
      'QUESTION $current OF $total';
  // TODO(l10n): needs Malayalam translation
  String mockTestProgressSemantics(int current, int total) =>
      'Question $current of $total';
  // TODO(l10n): needs Malayalam translation
  String mockTestTypeLine(String twoDigitNumber) =>
      '$twoDigitNumber / MULTIPLE CHOICE';
  // TODO(l10n): needs Malayalam translation
  String get mockTestNextQuestion => 'Next question';
  // TODO(l10n): needs Malayalam translation
  String get mockTestFinishTest => 'Finish test';
  // TODO(l10n): needs Malayalam translation
  String mockTestOptionSemantics(
    String letter,
    String text,
    int position,
    int total,
    bool selected,
  ) => selected
      ? '$letter, $text, selected, option $position of $total'
      : '$letter, $text, option $position of $total';

  // Review answers screen (13 · Review answers)
  // TODO(l10n): needs Malayalam translation
  String get reviewBarTitle => 'Mock test results';
  // TODO(l10n): needs Malayalam translation
  String get reviewBadgeLabel => 'REVIEW';
  // TODO(l10n): needs Malayalam translation
  String reviewOverline(String subject, int chapterNumber) =>
      '${subject.toUpperCase()} · CHAPTER $chapterNumber';
  // TODO(l10n): needs Malayalam translation
  String get reviewHeading => 'Review answers';
  // TODO(l10n): needs Malayalam translation
  String reviewQuestionPill(int number) => 'QUESTION $number';
  // TODO(l10n): needs Malayalam translation
  String reviewCorrectAnswerHeading(String optionText) =>
      'Correct answer: $optionText';
  // TODO(l10n): needs Malayalam translation
  String get reviewBackToResults => 'Back to results';
  // TODO(l10n): needs Malayalam translation
  String reviewOptionSemantics({
    required String letter,
    required String text,
    required int position,
    required int total,
    required bool isCorrect,
    required bool isUserChoice,
  }) {
    final String state;
    if (isCorrect && isUserChoice) {
      state = 'selected, correct answer';
    } else if (isCorrect) {
      state = 'correct answer';
    } else if (isUserChoice) {
      state = 'your answer, incorrect';
    } else {
      state = 'option';
    }
    return '$letter, $text, $state, $position of $total';
  }

  // Test results screen (12 · Test results)
  // TODO(l10n): needs Malayalam translation
  String get resultsBarTitle => 'Mock test results';
  // TODO(l10n): needs Malayalam translation
  String get resultsCloseSemantics => 'Close results';
  // TODO(l10n): needs Malayalam translation
  String get resultsBadgeComplete => 'COMPLETE';
  // TODO(l10n): needs Malayalam translation
  String resultsScoreTitle(int percent) => '$percent% score!';
  // TODO(l10n): needs Malayalam translation
  String resultsStarsMessage(int percent, int stars) {
    final starWord = stars == 1 ? 'star' : 'stars';
    if (stars == 0) {
      return 'Keep practising! Try again to earn stars.';
    }
    if (percent >= 80) {
      return 'Awesome work! You earned $stars $starWord.';
    }
    if (percent >= 50) {
      return 'Good effort! You earned $stars $starWord.';
    }
    return 'Keep practising! You earned $stars $starWord.';
  }

  // TODO(l10n): needs Malayalam translation
  String get resultsStatCorrect => 'Correct';
  // TODO(l10n): needs Malayalam translation
  String get resultsStatIncorrect => 'Incorrect';
  // TODO(l10n): needs Malayalam translation
  String get resultsStatCompleted => 'Completed';
  // TODO(l10n): needs Malayalam translation
  String resultsStatCorrectSemantics(int count) => '$count correct';
  // TODO(l10n): needs Malayalam translation
  String resultsStatIncorrectSemantics(int count) => '$count incorrect';
  // TODO(l10n): needs Malayalam translation
  String resultsStatCompletedSemantics(int percent) =>
      '$percent percent completed';
  // TODO(l10n): needs Malayalam translation
  String get resultsSectionSummary => 'Chapter summary';
  // TODO(l10n): needs Malayalam translation
  String resultsSummarySubtitle(String subject, String syllabusLabel) =>
      '$subject · $syllabusLabel';
  // TODO(l10n): needs Malayalam translation
  String get resultsReviewAnswers => 'Review answers';
  // TODO(l10n): needs Malayalam translation
  String get resultsTryAgain => 'Try again';
  // TODO(l10n): needs Malayalam translation
  String get resultsContinueLearning => 'Continue learning';

  // Daily GK screen (14 · Daily GK)
  // TODO(l10n): needs Malayalam translation
  String get gkBarTitle => 'Daily GK';
  // TODO(l10n): needs Malayalam translation
  String get gkHeroTitle => 'Today’s GK';
  // TODO(l10n): needs Malayalam translation
  String get gkHeroSubtitle => 'One new thing to learn today.';
  // TODO(l10n): needs Malayalam translation
  String gkReadMinutes(int minutes) => '$minutes MIN READ';
  // TODO(l10n): needs Malayalam translation
  String get gkKeyTakeawayOverline => 'KEY TAKEAWAY';
  // TODO(l10n): needs Malayalam translation
  String get gkEmptyMessage => 'No Daily GK items published.';
  // TODO(l10n): needs Malayalam translation
  String get gkUnavailableMessage => 'Daily GK is unavailable right now.';

  // Revise tab (16 · Revision Zone)
  // TODO(l10n): needs approved Malayalam copy
  String get reviseBarTitle => 'Revision Zone';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseClassBadge => 'CLASS 10';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseHeading => 'Choose a subject';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseSubtitle => 'Tap a subject to see its revision options.';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseOverallTitle => 'Overall progress';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseOverallSubtitle => 'Across all subjects';
  // TODO(l10n): needs approved Malayalam copy
  String get reviseSectionSubjects => 'Your subjects';
  // TODO(l10n): needs approved Malayalam copy
  String reviseSubjectCount(int count) => '$count subjects';

  // Profile tab (15 · Profile)
  // TODO(l10n): needs approved Malayalam copy
  String get profileBarTitle => 'My account';
  // TODO(l10n): needs approved Malayalam copy
  String get profileBadgeStudent => 'STUDENT';
  // TODO(l10n): needs approved Malayalam copy
  String profileAcademicYear(String year) => 'Academic year $year';
  // TODO(l10n): needs approved Malayalam copy
  String get profileCourseValidity => 'Course validity';
  // TODO(l10n): needs approved Malayalam copy
  String profileAccessEnds(String date) => 'Access ends $date';
  // TODO(l10n): needs approved Malayalam copy
  String get profileShareProgress => 'Share Progress';
  // TODO(l10n): needs approved Malayalam copy
  String get profileSectionPreferences => 'Preferences';
  // TODO(l10n): needs approved Malayalam copy
  String get profilePrefRevisionHistory => 'Revision history';
  // TODO(l10n): needs approved Malayalam copy
  String get profilePrefDownloadedLessons => 'Downloaded lessons';
  // TODO(l10n): needs approved Malayalam copy
  String get profilePrefLanguage => 'Language preferences (ML / EN)';
  // TODO(l10n): needs approved Malayalam copy
  String get profilePrefLogOut => 'Log out';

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
