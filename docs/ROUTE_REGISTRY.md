# Route Registry — Tudio App

All **70 routes** are registered in `lib/app/router/route_names.dart` (`AppRouteRegistry.all`) and wired in `lib/app/router/app_router.dart`.

- **13 Phase 2–8 routes** render functional screens backed by explicit development fixtures: `/login`, `/otp-verification`, `/profile/delete-account`, `/home`, `/learn`, `/learn/subjects`, `/learn/chapters`, `/learn/audio/player`, `/learn/notes/viewer`, `/profile/downloads`, `/tests/attempt`, `/tests/result`, `/explore`.
- **Remaining 57 routes** render a text-only `PlaceholderScreen` displaying their screen title (or an unavailable notice when a June 2027 feature flag is disabled).

## Shell Tabs (5)
1. **Home** (`/home`)
2. **Learn** (`/learn`)
3. **Tests** (`/tests`)
4. **Explore** (`/explore`)
5. **Profile** (`/profile`)

## Complete Route Inventory

| # | Screen Title | Route Name | Path | Phase | Auth | Onboarding | Feature Flag | Entitlement |
|---|---|---|---|---|---|---|---|---|
| 1 | Splash Screen | `splash` | `/splash` | Feb 2027 | No | No | — | No |
| 2 | Welcome / Intro | `welcome` | `/welcome` | Feb 2027 | No | No | — | No |
| 3 | Phone Login | `login` | `/login` | Feb 2027 | No | No | — | No |
| 4 | OTP Verification | `otpVerification` | `/otp-verification` | Feb 2027 | No | No | — | No |
| 5 | Gender | `onboardingGender` | `/onboarding/gender` | Feb 2027 | Yes | No | — | No |
| 6 | Age | `onboardingAge` | `/onboarding/age` | Feb 2027 | Yes | No | — | No |
| 7 | District | `onboardingDistrict` | `/onboarding/district` | Feb 2027 | Yes | No | — | No |
| 8 | Syllabus | `onboardingSyllabus` | `/onboarding/syllabus` | Feb 2027 | Yes | No | — | No |
| 9 | Class | `onboardingClass` | `/onboarding/class` | Feb 2027 | Yes | No | — | No |
| 10 | Stream Selection | `onboardingStream` | `/onboarding/stream` | June 2027 | Yes | No | `streamSelection` | No |
| 11 | Preferred Language | `onboardingLanguage` | `/onboarding/language` | Feb 2027 | Yes | No | — | No |
| 12 | GK Interest Selection | `onboardingGkInterests` | `/onboarding/gk-interests` | Feb 2027 | Yes | No | — | No |
| 13 | Home Dashboard | `home` | `/home` | Feb 2027 | Yes | Yes | — | No |
| 14 | Notifications | `notifications` | `/notifications` | Feb 2027 | Yes | Yes | — | No |
| 15 | Global Search | `globalSearch` | `/search` | Feb 2027 | Yes | Yes | — | No |
| 16 | Search Results / Content Detail | `searchResults` | `/search/results` | Feb 2027 | Yes | Yes | — | No |
| 17 | Learn Landing | `learn` | `/learn` | Feb 2027 | Yes | Yes | — | No |
| 18 | Syllabus Overview | `syllabusOverview` | `/learn/syllabus` | Feb 2027 | Yes | Yes | — | No |
| 19 | Subject List | `subjectList` | `/learn/subjects` | Feb 2027 | Yes | Yes | — | No |
| 20 | Subject Detail | `subjectDetail` | `/learn/subjects/detail` | Feb 2027 | Yes | Yes | — | No |
| 21 | Chapter List | `chapterList` | `/learn/chapters` | Feb 2027 | Yes | Yes | — | No |
| 22 | Chapter Overview | `chapterOverview` | `/learn/chapters/overview` | Feb 2027 | Yes | Yes | — | No |
| 23 | Teacher / Voice Selection | `teacherVoiceSelection` | `/learn/teacher-voice` | Feb 2027 | Yes | Yes | — | No |
| 24 | Language Selection | `languageSelection` | `/learn/language` | Feb 2027 | Yes | Yes | — | No |
| 25 | Audio Lesson List | `audioLessonList` | `/learn/audio` | Feb 2027 | Yes | Yes | `audioLessons` | Yes |
| 26 | Audio Player | `audioPlayer` | `/learn/audio/player` | Feb 2027 | Yes | Yes | `audioLessons` | Yes |
| 27 | Chapter Completion | `chapterCompletion` | `/learn/chapters/completion` | Feb 2027 | Yes | Yes | — | No |
| 28 | Notes List | `notesList` | `/learn/notes` | Feb 2027 | Yes | Yes | `notes` | Yes |
| 29 | Notes Viewer | `notesViewer` | `/learn/notes/viewer` | Feb 2027 | Yes | Yes | `notes` | Yes |
| 30 | Video Lesson List | `videoLessonList` | `/learn/video` | June 2027 | Yes | Yes | `videoLessons` | Yes |
| 31 | Protected Video Player | `protectedVideoPlayer` | `/learn/video/player` | June 2027 | Yes | Yes | `videoLessons` | Yes |
| 32 | Tests Dashboard | `tests` | `/tests` | Feb 2027 | Yes | Yes | — | No |
| 33 | Test List | `testList` | `/tests/list` | Feb 2027 | Yes | Yes | — | No |
| 34 | Test Instructions | `testInstructions` | `/tests/instructions` | Feb 2027 | Yes | Yes | — | No |
| 35 | Test Attempt | `testAttempt` | `/tests/attempt` | Feb 2027 | Yes | Yes | — | Yes |
| 36 | Question Palette | `questionPalette` | `/tests/palette` | Feb 2027 | Yes | Yes | — | No |
| 37 | Submit Confirmation | `submitConfirmation` | `/tests/submit-confirmation` | Feb 2027 | Yes | Yes | — | No |
| 38 | Test Result | `testResult` | `/tests/result` | Feb 2027 | Yes | Yes | — | No |
| 39 | Answer Review | `answerReview` | `/tests/review` | Feb 2027 | Yes | Yes | — | No |
| 40 | Test History | `testHistory` | `/tests/history` | Feb 2027 | Yes | Yes | — | No |
| 41 | Explore Landing | `explore` | `/explore` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 42 | GK Categories | `gkCategories` | `/explore/gk/categories` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 43 | GK Question / Information Detail | `gkDetail` | `/explore/gk/detail` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 44 | GK Explanation | `gkExplanation` | `/explore/gk/explanation` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 45 | GK Session Result | `gkSessionResult` | `/explore/gk/result` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 46 | GK History & Bookmarks | `gkHistoryBookmarks` | `/explore/gk/history` | Feb 2027 | Yes | Yes | `dailyGk` | No |
| 47 | Revision Dashboard | `revisionDashboard` | `/revision` | Feb 2027 | Yes | Yes | — | No |
| 48 | Revision Subject | `revisionSubject` | `/revision/subject` | Feb 2027 | Yes | Yes | — | No |
| 49 | Revision Chapter List | `revisionChapterList` | `/revision/chapters` | Feb 2027 | Yes | Yes | — | No |
| 50 | Revision Topic Detail | `revisionTopicDetail` | `/revision/topic` | Feb 2027 | Yes | Yes | — | No |
| 51 | Quick Notes | `quickNotes` | `/revision/quick-notes` | Feb 2027 | Yes | Yes | — | No |
| 52 | Revision Test | `revisionTest` | `/revision/test` | Feb 2027 | Yes | Yes | — | No |
| 53 | Revision Progress | `revisionProgress` | `/revision/progress` | Feb 2027 | Yes | Yes | — | No |
| 54 | Profile | `profile` | `/profile` | Feb 2027 | Yes | Yes | — | No |
| 55 | Edit Profile | `editProfile` | `/profile/edit` | Feb 2027 | Yes | Yes | — | No |
| 56 | Academic Details | `academicDetails` | `/profile/academic-details` | Feb 2027 | Yes | Yes | — | No |
| 57 | Learning Progress | `learningProgress` | `/profile/learning-progress` | Feb 2027 | Yes | Yes | — | No |
| 58 | Achievements | `achievements` | `/profile/achievements` | Feb 2027 | Yes | Yes | — | No |
| 59 | Settings | `settings` | `/profile/settings` | Feb 2027 | Yes | Yes | — | No |
| 60 | Language Settings | `languageSettings` | `/profile/settings/language` | Feb 2027 | Yes | Yes | — | No |
| 61 | Downloads / Offline Library | `downloads` | `/profile/downloads` | Feb 2027 | Yes | Yes | `downloads` | No |
| 62 | Help and Support | `helpSupport` | `/profile/support` | Feb 2027 | Yes | Yes | — | No |
| 63 | Privacy Policy | `privacyPolicy` | `/profile/privacy-policy` | Feb 2027 | No | No | — | No |
| 64 | Terms and Conditions | `termsConditions` | `/profile/terms` | Feb 2027 | No | No | — | No |
| 65 | Account Deletion Request | `accountDeletion` | `/profile/delete-account` | Feb 2027 | Yes | Yes | — | No |
| 66 | Subscription Plans | `subscriptionPlans` | `/subscriptions/plans` | June 2027 | Yes | Yes | `subscriptions` | No |
| 67 | Plan Details | `planDetails` | `/subscriptions/plan-details` | June 2027 | Yes | Yes | `subscriptions` | No |
| 68 | Payment | `payment` | `/subscriptions/payment` | June 2027 | Yes | Yes | `payments` | No |
| 69 | Payment Status | `paymentStatus` | `/subscriptions/payment-status` | June 2027 | Yes | Yes | `payments` | No |
| 70 | Subscription History | `subscriptionHistory` | `/subscriptions/history` | June 2027 | Yes | Yes | `subscriptions` | No |
