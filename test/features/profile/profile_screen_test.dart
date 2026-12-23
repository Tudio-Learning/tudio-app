import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';
import 'package:tudio_app/features/profile/domain/entities/profile_entities.dart';
import 'package:tudio_app/features/profile/presentation/controllers/profile_controller.dart';
import 'package:tudio_app/features/profile/presentation/screens/profile_screen.dart';
import 'package:tudio_app/l10n/app_localizations.dart';

class _SeededProfileController extends ProfileController {
  _SeededProfileController(this._profile);

  final StudentProfile? _profile;

  @override
  ProfileState build() => ProfileState(profile: _profile);
}

Future<void> _loadInterFonts() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter-ExtraBold.ttf'));
  await loader.load();
}

StudentProfile _student({required String name, required String gender}) =>
    StudentProfile(
      accountId: 'stu-1',
      name: name,
      district: 'Ernakulam',
      school: 'GHSS',
      classLevel: 10,
      academicYear: '2026–27',
      dateOfBirthIso: '2011-05-10',
      gender: gender,
    );

Widget _buildProfileApp({
  StudentProfile? profile,
  MediaQueryData? mediaQueryData,
}) {
  Widget home = const ProfileScreen();
  if (mediaQueryData != null) {
    home = MediaQuery(data: mediaQueryData, child: home);
  }
  return ProviderScope(
    key: UniqueKey(),
    overrides: [
      profileControllerProvider.overrideWith(
        () => _SeededProfileController(profile),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: home,
    ),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadInterFonts();
  });

  group('ProfileScreen (15 · Profile)', () {
    test('maps gender to avatar asset with female fallback', () {
      expect(
        profileAvatarAssetForGender('female'),
        'assets/illustrations/avatar_female.png',
      );
      expect(
        profileAvatarAssetForGender('Male'),
        'assets/illustrations/avatar_male.png',
      );
      expect(
        profileAvatarAssetForGender('other'),
        'assets/illustrations/avatar_female.png',
      );
      expect(
        profileAvatarAssetForGender(null),
        'assets/illustrations/avatar_female.png',
      );
    });

    testWidgets('shows default name when unset and profile name when set', (
      tester,
    ) async {
      await tester.pumpWidget(_buildProfileApp());
      await tester.pumpAndSettle();
      expect(find.text('Ananya Krishnan'), findsOneWidget);

      await tester.pumpWidget(
        _buildProfileApp(
          profile: _student(name: 'Rahul Nair', gender: 'male'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Rahul Nair'), findsOneWidget);
    });

    testWidgets('wraps 40-char and Malayalam names cleanly without overflow', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildProfileApp(
          profile: _student(
            name: 'Aishwarya Lakshmi Narayanan Subramanian',
            gender: 'female',
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        _buildProfileApp(
          profile: _student(name: 'അനന്യ കൃഷ്ണൻ', gender: 'female'),
        ),
      );
      await tester.pumpAndSettle();
      final nameWidget = tester.widget<Text>(
        find.byKey(const ValueKey('profile-identity-name')),
      );
      expect(nameWidget.style?.fontFamily, AppTypography.malayalamFontFamily);
      expect(nameWidget.style?.letterSpacing, 0);
      expect(tester.takeException(), isNull);
    });

    testWidgets('exposes button semantics on preference rows', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_buildProfileApp());
      await tester.pumpAndSettle();

      final node = tester.getSemantics(
        find.byKey(const ValueKey('profile-row-history')),
      );
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.flagsCollection.isSelected, Tristate.none);
      handle.dispose();
    });

    testWidgets('renders without overflow at 360x640 and 1.5x text scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildProfileApp(
          mediaQueryData: const MediaQueryData(
            size: Size(360, 640),
            textScaler: TextScaler.linear(1.5),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
