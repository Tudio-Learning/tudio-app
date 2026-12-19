import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/app/router/route_names.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/profile/presentation/controllers/personal_setup_controller.dart';
import 'package:tudio_app/features/profile/presentation/screens/personal_setup_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _TestAuthController extends AuthController {
  _TestAuthController(this._initial);

  final AuthState _initial;

  @override
  AuthState build() => _initial;

  void setAuthState(AuthState next) {
    state = next;
  }
}

class _SeededPersonalSetupNotifier extends PersonalSetupNotifier {
  _SeededPersonalSetupNotifier(this._seed);

  final PersonalSetupState _seed;

  @override
  PersonalSetupState build() => _seed;
}

Widget _buildSetupApp({
  Locale locale = const Locale('en'),
  PersonalSetupState? seededState,
  MediaQueryData? mediaQueryData,
}) {
  final overrides = [
    if (seededState != null)
      personalSetupProvider.overrideWith(
        () => _SeededPersonalSetupNotifier(seededState),
      ),
  ];

  final router = GoRouter(
    initialLocation: RoutePaths.onboardingGender,
    routes: [
      GoRoute(
        path: RoutePaths.onboardingGender,
        builder: (context, state) {
          Widget screen = const PersonalSetupScreen();
          if (mediaQueryData != null) {
            screen = MediaQuery(data: mediaQueryData, child: screen);
          }
          return Localizations(
            locale: locale,
            delegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            child: screen,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.onboardingSyllabus,
        builder: (context, state) =>
            const Scaffold(body: SizedBox(key: ValueKey('syllabus-route'))),
      ),
    ],
  );

  return ProviderScope(
    overrides: overrides,
    child: MaterialApp.router(
      theme: AppTheme.forLocale(locale),
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    ),
  );
}

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('PersonalSetupNotifier', () {
    test('defaults to age 15, empty name, null gender/district, invalid', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final state = container.read(personalSetupProvider);
      expect(state.name, '');
      expect(state.gender, isNull);
      expect(state.age, 15);
      expect(state.district, isNull);
      expect(state.isValid, isFalse);
    });

    test('becomes valid when name, gender, and district are set', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(personalSetupProvider.notifier);
      notifier.setName('  Ananya  ');
      notifier.setGender(PersonalGender.female);
      expect(container.read(personalSetupProvider).isValid, isFalse);

      notifier.setDistrict('Ernakulam');
      expect(container.read(personalSetupProvider).isValid, isTrue);

      notifier.setAge(99);
      expect(container.read(personalSetupProvider).age, 20);
      notifier.setAge(3);
      expect(container.read(personalSetupProvider).age, 11);
    });

    test('resets when auth accountId changes or user signs out', () {
      final authNotifier = _TestAuthController(
        const AuthState(
          status: AuthLifecycleStatus.authenticatedIncompleteOnboarding,
          accountId: 'acc-1',
        ),
      );
      final container = ProviderContainer(
        overrides: [authControllerProvider.overrideWith(() => authNotifier)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(personalSetupProvider.notifier);
      notifier.setName('Ananya');
      notifier.setGender(PersonalGender.female);
      notifier.setDistrict('Ernakulam');
      expect(container.read(personalSetupProvider).isValid, isTrue);

      authNotifier.setAuthState(
        const AuthState(status: AuthLifecycleStatus.signedOut),
      );
      expect(container.read(personalSetupProvider).name, '');
      expect(container.read(personalSetupProvider).gender, isNull);
      expect(container.read(personalSetupProvider).district, isNull);
    });
  });

  group('PersonalSetupScreen', () {
    testWidgets('renders localized strings in en and ml', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(_buildSetupApp(locale: locale));
        await tester.pumpAndSettle();

        expect(find.text('Set up your profile'), findsOneWidget);
        expect(find.text('STEP 1 / 2'), findsOneWidget);
        expect(find.text('Let’s get to know you!'), findsOneWidget);
        expect(
          find.text('Add your details to personalize your lessons.'),
          findsOneWidget,
        );
        expect(find.text('Full name'), findsOneWidget);
        expect(find.text('Gender'), findsOneWidget);
        expect(find.text('Age'), findsOneWidget);
        expect(find.text('15 years'), findsOneWidget);
        expect(find.text('District (Kerala)'), findsOneWidget);
        expect(find.text('Continue'), findsOneWidget);
      }
    });

    testWidgets(
      'enables Continue only when valid and navigates to onboardingSyllabus',
      (tester) async {
        await tester.pumpWidget(_buildSetupApp());
        await tester.pumpAndSettle();

        var continueSemantics = tester.getSemantics(
          find.byType(AppPrimaryButton),
        );
        expect(continueSemantics.flagsCollection.isButton, isTrue);
        expect(continueSemantics.flagsCollection.isEnabled, Tristate.isFalse);

        await tester.enterText(
          find.byKey(const ValueKey('setup-name-field')),
          'Ananya Krishnan',
        );
        await tester.pump();
        await tester.tap(find.text('Female'));
        await tester.pump();

        continueSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(continueSemantics.flagsCollection.isEnabled, Tristate.isFalse);

        await tester.ensureVisible(
          find.byKey(const ValueKey('setup-district-dropdown')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('setup-district-dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Ernakulam').last);
        await tester.pumpAndSettle();

        continueSemantics = tester.getSemantics(find.byType(AppPrimaryButton));
        expect(continueSemantics.flagsCollection.isEnabled, Tristate.isTrue);

        await tester.tap(find.byKey(const ValueKey('setup-continue-button')));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('syllabus-route')), findsOneWidget);
      },
    );

    testWidgets('renders without overflow at 1.5x scale and 390x500 window', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildSetupApp(
          mediaQueryData: const MediaQueryData(
            size: Size(390, 500),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('setup-name-field')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('setup-continue-button')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('at 390x844 with 47/34 safe area matches Figma rects', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);

      await tester.pumpWidget(
        _buildSetupApp(
          seededState: const PersonalSetupState(
            gender: PersonalGender.female,
            district: 'Ernakulam',
          ),
        ),
      );
      await tester.pumpAndSettle();

      final backCircleRect = tester.getRect(
        find.descendant(
          of: find.byKey(const ValueKey('setup-back-button')),
          matching: find.byType(Container),
        ),
      );
      final titleRect = tester.getRect(
        find.byKey(const ValueKey('setup-bar-title')),
      );
      final badgeRect = tester.getRect(
        find.byKey(const ValueKey('setup-step-badge')),
      );
      final progressSegments = tester
          .widgetList<Container>(
            find.descendant(
              of: find.byKey(const ValueKey('setup-progress')),
              matching: find.byType(Container),
            ),
          )
          .toList();
      final seg1Rect = tester.getRect(find.byWidget(progressSegments[0]));
      final seg2Rect = tester.getRect(find.byWidget(progressSegments[1]));
      final headingRect = tester.getRect(
        find.byKey(const ValueKey('setup-heading')),
      );
      final subtitleRect = tester.getRect(
        find.byKey(const ValueKey('setup-subtitle')),
      );
      final nameCardRect = tester.getRect(
        find.byKey(const ValueKey('setup-name-card')),
      );
      final nameFieldRect = tester.getRect(
        find.byKey(const ValueKey('setup-name-input')),
      );
      final genderCardRect = tester.getRect(
        find.byKey(const ValueKey('setup-gender-card')),
      );
      final malePillRect = tester.getRect(
        find.byKey(const ValueKey('setup-gender-male')),
      );
      final femalePillRect = tester.getRect(
        find.byKey(const ValueKey('setup-gender-female')),
      );
      final otherPillRect = tester.getRect(
        find.byKey(const ValueKey('setup-gender-other')),
      );
      final ageCardRect = tester.getRect(
        find.byKey(const ValueKey('setup-age-card')),
      );
      final sliderRect = tester.getRect(
        find.byKey(const ValueKey('setup-age-slider')),
      );
      final districtCardRect = tester.getRect(
        find.byKey(const ValueKey('setup-district-card')),
      );
      final dropdownRect = tester.getRect(
        find.descendant(
          of: find.byKey(const ValueKey('setup-district-dropdown')),
          matching: find.byType(DropdownButtonFormField<String>),
        ),
      );
      final continueRect = tester.getRect(
        find.byKey(const ValueKey('setup-continue-button')),
      );

      const expectedTextLeft = 50.3;
      final placeholderRect = tester.getRect(find.text('Enter your full name'));
      final dropdownValueRect = tester.getRect(find.text('Ernakulam'));

      await tester.enterText(
        find.byKey(const ValueKey('setup-name-input')),
        'Ananya Krishnan',
      );
      await tester.pump();
      final filledNameRect = tester.getRect(find.text('Ananya Krishnan'));

      final checks = <(String, double, double)>[
        ('placeholder.left', placeholderRect.left, expectedTextLeft),
        ('dropdownValue.left', dropdownValueRect.left, expectedTextLeft),
        ('filledName.left', filledNameRect.left, expectedTextLeft),
        ('back.left', backCircleRect.left, 20),
        ('back.top', backCircleRect.top, 57),
        ('back.width', backCircleRect.width, 40),
        ('back.height', backCircleRect.height, 40),
        ('title.left', titleRect.left, 72),
        ('title.top', titleRect.top, 67),
        ('badge.left', badgeRect.left, 275),
        ('badge.right', badgeRect.right, 370),
        ('badge.top', badgeRect.top, 62),
        ('badge.width', badgeRect.width, 95),
        ('badge.height', badgeRect.height, 30),
        ('progress.left', seg1Rect.left, 20),
        ('progress.right', seg2Rect.right, 370),
        ('progress.gap', seg2Rect.left - seg1Rect.right, 13),
        ('progress.top', seg1Rect.top, 112),
        ('heading.left', headingRect.left, 20),
        ('heading.top', headingRect.top, 138),
        ('subtitle.left', subtitleRect.left, 20),
        ('subtitle.top', subtitleRect.top, 179),
        ('nameCard.left', nameCardRect.left, 20),
        ('nameCard.top', nameCardRect.top, 219),
        ('nameCard.width', nameCardRect.width, 350),
        ('nameCard.height', nameCardRect.height, 126),
        ('nameField.width', nameFieldRect.width, 318),
        ('nameField.height', nameFieldRect.height, 50),
        ('genderCard.left', genderCardRect.left, 20),
        ('genderCard.top', genderCardRect.top, 357),
        ('genderCard.width', genderCardRect.width, 350),
        ('genderCard.height', genderCardRect.height, 98),
        ('malePill.width', malePillRect.width, 100.7),
        ('malePill.height', malePillRect.height, 42),
        ('femalePill.width', femalePillRect.width, 100.7),
        ('otherPill.width', otherPillRect.width, 100.7),
        ('pills.gap', femalePillRect.left - malePillRect.right, 8),
        ('ageCard.left', ageCardRect.left, 20),
        ('ageCard.top', ageCardRect.top, 467),
        ('ageCard.width', ageCardRect.width, 350),
        ('ageCard.height', ageCardRect.height, 120),
        ('slider.left', sliderRect.left, 40),
        ('slider.right', sliderRect.right, 350),
        ('districtCard.left', districtCardRect.left, 20),
        ('districtCard.top', districtCardRect.top, 599),
        ('districtCard.width', districtCardRect.width, 350),
        ('districtCard.height', districtCardRect.height, 110),
        ('dropdown.width', dropdownRect.width, 318),
        ('dropdown.height', dropdownRect.height, 52),
        ('continue.left', continueRect.left, 20),
        ('continue.top', continueRect.top, 752),
        ('continue.width', continueRect.width, 350),
        ('continue.height', continueRect.height, 54),
      ];

      final failures = <String>[];
      for (final (name, actual, expected) in checks) {
        final diff = (actual - expected).abs();
        if (diff > 1.5) {
          failures.add(
            '$name: expected $expected, actual $actual (diff $diff)',
          );
        }
      }
      expect(failures, isEmpty, reason: failures.join('\n'));
    });

    testWidgets(
      'text styles and rendered text metrics match Figma at 390x844',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        tester.view.padding = const FakeViewPadding(top: 47, bottom: 34);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPadding);

        await tester.pumpWidget(
          _buildSetupApp(
            seededState: const PersonalSetupState(
              gender: PersonalGender.female,
              district: 'Ernakulam',
            ),
          ),
        );
        await tester.pumpAndSettle();

        final headingWidget = tester.widget<Text>(
          find.byKey(const ValueKey('setup-heading')),
        );
        expect(headingWidget.style?.fontSize, 26);
        expect(headingWidget.style?.fontWeight, FontWeight.w800);
        expect(headingWidget.style?.letterSpacing, -2.02);
        expect(headingWidget.style?.height, closeTo(36 / 26, 0.001));

        final headingSize = tester.getSize(
          find.byKey(const ValueKey('setup-heading')),
        );
        final subtitleSize = tester.getSize(
          find.byKey(const ValueKey('setup-subtitle')),
        );
        final cardTitleSize = tester.getSize(find.text('Full name'));
        final placeholderSize = tester.getSize(
          find.text('Enter your full name'),
        );
        final helperSize = tester.getSize(
          find.text('Use the name you’d like to see on your profile.'),
        );
        final ageLabelSize = tester.getSize(find.text('15 years'));

        const expectedTextLeft = 50.3;
        final placeholderRect = tester.getRect(
          find.text('Enter your full name'),
        );
        final dropdownValueRect = tester.getRect(find.text('Ernakulam'));

        await tester.enterText(
          find.byKey(const ValueKey('setup-name-input')),
          'Ananya Krishnan',
        );
        await tester.pump();
        final filledNameRect = tester.getRect(find.text('Ananya Krishnan'));

        final checks = <(String, double, double)>[
          ('placeholder.left', placeholderRect.left, expectedTextLeft),
          ('dropdownValue.left', dropdownValueRect.left, expectedTextLeft),
          ('filledName.left', filledNameRect.left, expectedTextLeft),
          ('heading.width', headingSize.width, 350),
          ('heading.height', headingSize.height, 36),
          ('subtitle.width', subtitleSize.width, 350),
          ('subtitle.height', subtitleSize.height, 20),
          ('cardTitle.height', cardTitleSize.height, 20),
          ('placeholder.height', placeholderSize.height, 20),
          ('helper.height', helperSize.height, 17),
          ('ageLabel.height', ageLabelSize.height, 16),
        ];

        final failures = <String>[];
        for (final (name, actual, expected) in checks) {
          final diff = (actual - expected).abs();
          if (diff > 1.5) {
            failures.add(
              '$name: expected $expected, actual $actual (diff $diff)',
            );
          }
        }
        expect(failures, isEmpty, reason: failures.join('\n'));
      },
    );
  });
}
