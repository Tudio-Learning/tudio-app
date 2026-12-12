import '../config/feature_flags.dart';

/// Centralized route names.
abstract final class RouteNames {
  // Entry and onboarding
  static const String splash = 'splash';
  static const String welcome = 'welcome';
  static const String login = 'login';
  static const String otpVerification = 'otpVerification';
  static const String onboardingGender = 'onboardingGender';
  static const String onboardingAge = 'onboardingAge';
  static const String onboardingDistrict = 'onboardingDistrict';
  static const String onboardingSyllabus = 'onboardingSyllabus';
  static const String onboardingClass = 'onboardingClass';
  static const String onboardingStream = 'onboardingStream';
  static const String onboardingLanguage = 'onboardingLanguage';
  static const String onboardingGkInterests = 'onboardingGkInterests';

  // Home and discovery
  static const String home = 'home';
  static const String notifications = 'notifications';
  static const String globalSearch = 'globalSearch';
  static const String searchResults = 'searchResults';

  // Learn and curriculum
  static const String learn = 'learn';
  static const String syllabusOverview = 'syllabusOverview';
  static const String subjectList = 'subjectList';
  static const String subjectDetail = 'subjectDetail';
  static const String chapterList = 'chapterList';
  static const String chapterOverview = 'chapterOverview';
  static const String teacherVoiceSelection = 'teacherVoiceSelection';
  static const String languageSelection = 'languageSelection';
  static const String audioLessonList = 'audioLessonList';
  static const String audioPlayer = 'audioPlayer';
  static const String chapterCompletion = 'chapterCompletion';
  static const String notesList = 'notesList';
  static const String notesViewer = 'notesViewer';
  static const String videoLessonList = 'videoLessonList';
  static const String protectedVideoPlayer = 'protectedVideoPlayer';

  // Tests and assessments
  static const String tests = 'tests';
  static const String testList = 'testList';
  static const String testInstructions = 'testInstructions';
  static const String testAttempt = 'testAttempt';
  static const String questionPalette = 'questionPalette';
  static const String submitConfirmation = 'submitConfirmation';
  static const String testResult = 'testResult';
  static const String answerReview = 'answerReview';
  static const String testHistory = 'testHistory';

  // Daily GK / Explore
  static const String explore = 'explore';
  static const String gkCategories = 'gkCategories';
  static const String gkDetail = 'gkDetail';
  static const String gkExplanation = 'gkExplanation';
  static const String gkSessionResult = 'gkSessionResult';
  static const String gkHistoryBookmarks = 'gkHistoryBookmarks';

  // Revision
  static const String revisionDashboard = 'revisionDashboard';
  static const String revisionSubject = 'revisionSubject';
  static const String revisionChapterList = 'revisionChapterList';
  static const String revisionTopicDetail = 'revisionTopicDetail';
  static const String quickNotes = 'quickNotes';
  static const String revisionTest = 'revisionTest';
  static const String revisionProgress = 'revisionProgress';

  // Profile and account
  static const String profile = 'profile';
  static const String editProfile = 'editProfile';
  static const String academicDetails = 'academicDetails';
  static const String learningProgress = 'learningProgress';
  static const String achievements = 'achievements';
  static const String settings = 'settings';
  static const String languageSettings = 'languageSettings';
  static const String downloads = 'downloads';
  static const String helpSupport = 'helpSupport';
  static const String privacyPolicy = 'privacyPolicy';
  static const String termsConditions = 'termsConditions';
  static const String accountDeletion = 'accountDeletion';

  // June subscription
  static const String subscriptionPlans = 'subscriptionPlans';
  static const String planDetails = 'planDetails';
  static const String payment = 'payment';
  static const String paymentStatus = 'paymentStatus';
  static const String subscriptionHistory = 'subscriptionHistory';
}

/// Centralized route paths.
abstract final class RoutePaths {
  // Entry and onboarding
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String otpVerification = '/otp-verification';
  static const String onboardingGender = '/onboarding/gender';
  static const String onboardingAge = '/onboarding/age';
  static const String onboardingDistrict = '/onboarding/district';
  static const String onboardingSyllabus = '/onboarding/syllabus';
  static const String onboardingClass = '/onboarding/class';
  static const String onboardingStream = '/onboarding/stream';
  static const String onboardingLanguage = '/onboarding/language';
  static const String onboardingGkInterests = '/onboarding/gk-interests';

  // Home and discovery
  static const String home = '/home';
  static const String notifications = '/notifications';
  static const String globalSearch = '/search';
  static const String searchResults = '/search/results';

  // Learn and curriculum
  static const String learn = '/learn';
  static const String syllabusOverview = '/learn/syllabus';
  static const String subjectList = '/learn/subjects';
  static const String subjectDetail = '/learn/subjects/detail';
  static const String chapterList = '/learn/chapters';
  static const String chapterOverview = '/learn/chapters/overview';
  static const String teacherVoiceSelection = '/learn/teacher-voice';
  static const String languageSelection = '/learn/language';
  static const String audioLessonList = '/learn/audio';
  static const String audioPlayer = '/learn/audio/player';
  static const String chapterCompletion = '/learn/chapters/completion';
  static const String notesList = '/learn/notes';
  static const String notesViewer = '/learn/notes/viewer';
  static const String videoLessonList = '/learn/video';
  static const String protectedVideoPlayer = '/learn/video/player';

  // Tests and assessments
  static const String tests = '/tests';
  static const String testList = '/tests/list';
  static const String testInstructions = '/tests/instructions';
  static const String testAttempt = '/tests/attempt';
  static const String questionPalette = '/tests/palette';
  static const String submitConfirmation = '/tests/submit-confirmation';
  static const String testResult = '/tests/result';
  static const String answerReview = '/tests/review';
  static const String testHistory = '/tests/history';

  // Daily GK / Explore
  static const String explore = '/explore';
  static const String gkCategories = '/explore/gk/categories';
  static const String gkDetail = '/explore/gk/detail';
  static const String gkExplanation = '/explore/gk/explanation';
  static const String gkSessionResult = '/explore/gk/result';
  static const String gkHistoryBookmarks = '/explore/gk/history';

  // Revision
  static const String revisionDashboard = '/revision';
  static const String revisionSubject = '/revision/subject';
  static const String revisionChapterList = '/revision/chapters';
  static const String revisionTopicDetail = '/revision/topic';
  static const String quickNotes = '/revision/quick-notes';
  static const String revisionTest = '/revision/test';
  static const String revisionProgress = '/revision/progress';

  // Profile and account
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String academicDetails = '/profile/academic-details';
  static const String learningProgress = '/profile/learning-progress';
  static const String achievements = '/profile/achievements';
  static const String settings = '/profile/settings';
  static const String languageSettings = '/profile/settings/language';
  static const String downloads = '/profile/downloads';
  static const String helpSupport = '/profile/support';
  static const String privacyPolicy = '/profile/privacy-policy';
  static const String termsConditions = '/profile/terms';
  static const String accountDeletion = '/profile/delete-account';

  // June subscription
  static const String subscriptionPlans = '/subscriptions/plans';
  static const String planDetails = '/subscriptions/plan-details';
  static const String payment = '/subscriptions/payment';
  static const String paymentStatus = '/subscriptions/payment-status';
  static const String subscriptionHistory = '/subscriptions/history';
}

/// Governance metadata for a registered route.
class RouteMetadata {
  const RouteMetadata({
    required this.name,
    required this.path,
    required this.title,
    required this.requiresAuth,
    required this.requiresOnboarding,
    required this.releasePhase,
    this.requiresEntitlement = false,
    this.isFeatureEnabled,
  });

  final String name;
  final String path;
  final String title;
  final bool requiresAuth;
  final bool requiresOnboarding;
  final ReleasePhase releasePhase;
  final bool requiresEntitlement;
  final bool Function(FeatureFlags flags)? isFeatureEnabled;

  bool isEnabledFor(FeatureFlags flags) {
    if (isFeatureEnabled == null) return true;
    return isFeatureEnabled!(flags);
  }
}

/// Complete registry of all 70 student-facing routes in Tudio App.
abstract final class AppRouteRegistry {
  static bool _videoEnabled(FeatureFlags f) => f.videoLessons;
  static bool _subscriptionsEnabled(FeatureFlags f) => f.subscriptions;
  static bool _paymentsEnabled(FeatureFlags f) => f.payments;
  static bool _streamEnabled(FeatureFlags f) => f.streamSelection;
  static bool _audioEnabled(FeatureFlags f) => f.audioLessons;
  static bool _notesEnabled(FeatureFlags f) => f.notes;
  static bool _dailyGkEnabled(FeatureFlags f) => f.dailyGk;
  static bool _downloadsEnabled(FeatureFlags f) => f.downloads;

  static final List<RouteMetadata> all = [
    // Entry and onboarding (12)
    const RouteMetadata(
      name: RouteNames.splash,
      path: RoutePaths.splash,
      title: 'Splash Screen',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.welcome,
      path: RoutePaths.welcome,
      title: 'Welcome / Intro',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.login,
      path: RoutePaths.login,
      title: 'Phone Login',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.otpVerification,
      path: RoutePaths.otpVerification,
      title: 'OTP Verification',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingGender,
      path: RoutePaths.onboardingGender,
      title: 'Gender',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingAge,
      path: RoutePaths.onboardingAge,
      title: 'Age',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingDistrict,
      path: RoutePaths.onboardingDistrict,
      title: 'District',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingSyllabus,
      path: RoutePaths.onboardingSyllabus,
      title: 'Syllabus',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingClass,
      path: RoutePaths.onboardingClass,
      title: 'Class',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingStream,
      path: RoutePaths.onboardingStream,
      title: 'Stream Selection',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _streamEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingLanguage,
      path: RoutePaths.onboardingLanguage,
      title: 'Preferred Language',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.onboardingGkInterests,
      path: RoutePaths.onboardingGkInterests,
      title: 'GK Interest Selection',
      requiresAuth: true,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),

    // Home and discovery (4)
    const RouteMetadata(
      name: RouteNames.home,
      path: RoutePaths.home,
      title: 'Home Dashboard',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.notifications,
      path: RoutePaths.notifications,
      title: 'Notifications',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.globalSearch,
      path: RoutePaths.globalSearch,
      title: 'Global Search',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.searchResults,
      path: RoutePaths.searchResults,
      title: 'Search Results / Content Detail',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),

    // Learn and curriculum (15)
    const RouteMetadata(
      name: RouteNames.learn,
      path: RoutePaths.learn,
      title: 'Learn Landing',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.syllabusOverview,
      path: RoutePaths.syllabusOverview,
      title: 'Syllabus Overview',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.subjectList,
      path: RoutePaths.subjectList,
      title: 'Subject List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.subjectDetail,
      path: RoutePaths.subjectDetail,
      title: 'Subject Detail',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.chapterList,
      path: RoutePaths.chapterList,
      title: 'Chapter List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.chapterOverview,
      path: RoutePaths.chapterOverview,
      title: 'Chapter Overview',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.teacherVoiceSelection,
      path: RoutePaths.teacherVoiceSelection,
      title: 'Teacher / Voice Selection',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.languageSelection,
      path: RoutePaths.languageSelection,
      title: 'Language Selection',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.audioLessonList,
      path: RoutePaths.audioLessonList,
      title: 'Audio Lesson List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      requiresEntitlement: true,
      isFeatureEnabled: _audioEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.audioPlayer,
      path: RoutePaths.audioPlayer,
      title: 'Audio Player',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      requiresEntitlement: true,
      isFeatureEnabled: _audioEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.chapterCompletion,
      path: RoutePaths.chapterCompletion,
      title: 'Chapter Completion',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.notesList,
      path: RoutePaths.notesList,
      title: 'Notes List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      requiresEntitlement: true,
      isFeatureEnabled: _notesEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.notesViewer,
      path: RoutePaths.notesViewer,
      title: 'Notes Viewer',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      requiresEntitlement: true,
      isFeatureEnabled: _notesEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.videoLessonList,
      path: RoutePaths.videoLessonList,
      title: 'Video Lesson List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      requiresEntitlement: true,
      isFeatureEnabled: _videoEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.protectedVideoPlayer,
      path: RoutePaths.protectedVideoPlayer,
      title: 'Protected Video Player',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      requiresEntitlement: true,
      isFeatureEnabled: _videoEnabled,
    ),

    // Tests and assessments (9)
    const RouteMetadata(
      name: RouteNames.tests,
      path: RoutePaths.tests,
      title: 'Tests Dashboard',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.testList,
      path: RoutePaths.testList,
      title: 'Test List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.testInstructions,
      path: RoutePaths.testInstructions,
      title: 'Test Instructions',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.testAttempt,
      path: RoutePaths.testAttempt,
      title: 'Test Attempt',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      requiresEntitlement: true,
    ),
    const RouteMetadata(
      name: RouteNames.questionPalette,
      path: RoutePaths.questionPalette,
      title: 'Question Palette',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.submitConfirmation,
      path: RoutePaths.submitConfirmation,
      title: 'Submit Confirmation',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.testResult,
      path: RoutePaths.testResult,
      title: 'Test Result',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.answerReview,
      path: RoutePaths.answerReview,
      title: 'Answer Review',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.testHistory,
      path: RoutePaths.testHistory,
      title: 'Test History',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),

    // Daily GK / Explore (6)
    const RouteMetadata(
      name: RouteNames.explore,
      path: RoutePaths.explore,
      title: 'Explore Landing',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.gkCategories,
      path: RoutePaths.gkCategories,
      title: 'GK Categories',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.gkDetail,
      path: RoutePaths.gkDetail,
      title: 'GK Question / Information Detail',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.gkExplanation,
      path: RoutePaths.gkExplanation,
      title: 'GK Explanation',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.gkSessionResult,
      path: RoutePaths.gkSessionResult,
      title: 'GK Session Result',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.gkHistoryBookmarks,
      path: RoutePaths.gkHistoryBookmarks,
      title: 'GK History & Bookmarks',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _dailyGkEnabled,
    ),

    // Revision (7)
    const RouteMetadata(
      name: RouteNames.revisionDashboard,
      path: RoutePaths.revisionDashboard,
      title: 'Revision Dashboard',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.revisionSubject,
      path: RoutePaths.revisionSubject,
      title: 'Revision Subject',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.revisionChapterList,
      path: RoutePaths.revisionChapterList,
      title: 'Revision Chapter List',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.revisionTopicDetail,
      path: RoutePaths.revisionTopicDetail,
      title: 'Revision Topic Detail',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.quickNotes,
      path: RoutePaths.quickNotes,
      title: 'Quick Notes',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.revisionTest,
      path: RoutePaths.revisionTest,
      title: 'Revision Test',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.revisionProgress,
      path: RoutePaths.revisionProgress,
      title: 'Revision Progress',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),

    // Profile and account (12)
    const RouteMetadata(
      name: RouteNames.profile,
      path: RoutePaths.profile,
      title: 'Profile',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.editProfile,
      path: RoutePaths.editProfile,
      title: 'Edit Profile',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.academicDetails,
      path: RoutePaths.academicDetails,
      title: 'Academic Details',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.learningProgress,
      path: RoutePaths.learningProgress,
      title: 'Learning Progress',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.achievements,
      path: RoutePaths.achievements,
      title: 'Achievements',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.settings,
      path: RoutePaths.settings,
      title: 'Settings',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.languageSettings,
      path: RoutePaths.languageSettings,
      title: 'Language Settings',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.downloads,
      path: RoutePaths.downloads,
      title: 'Downloads / Offline Library',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
      isFeatureEnabled: _downloadsEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.helpSupport,
      path: RoutePaths.helpSupport,
      title: 'Help and Support',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.privacyPolicy,
      path: RoutePaths.privacyPolicy,
      title: 'Privacy Policy',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.termsConditions,
      path: RoutePaths.termsConditions,
      title: 'Terms and Conditions',
      requiresAuth: false,
      requiresOnboarding: false,
      releasePhase: ReleasePhase.february2027,
    ),
    const RouteMetadata(
      name: RouteNames.accountDeletion,
      path: RoutePaths.accountDeletion,
      title: 'Account Deletion Request',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.february2027,
    ),

    // June subscription (5)
    const RouteMetadata(
      name: RouteNames.subscriptionPlans,
      path: RoutePaths.subscriptionPlans,
      title: 'Subscription Plans',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _subscriptionsEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.planDetails,
      path: RoutePaths.planDetails,
      title: 'Plan Details',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _subscriptionsEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.payment,
      path: RoutePaths.payment,
      title: 'Payment',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _paymentsEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.paymentStatus,
      path: RoutePaths.paymentStatus,
      title: 'Payment Status',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _paymentsEnabled,
    ),
    const RouteMetadata(
      name: RouteNames.subscriptionHistory,
      path: RoutePaths.subscriptionHistory,
      title: 'Subscription History',
      requiresAuth: true,
      requiresOnboarding: true,
      releasePhase: ReleasePhase.june2027,
      isFeatureEnabled: _subscriptionsEnabled,
    ),
  ];

  static final Map<String, RouteMetadata> _byPath = {
    for (final route in all) route.path: route,
  };

  static RouteMetadata? findByPath(String path) => _byPath[path];
}
