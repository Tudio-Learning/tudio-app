import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tudio_app/app/config/app_config.dart';
import 'package:tudio_app/app/config/environment.dart';
import 'package:tudio_app/app/config/feature_flags.dart';
import 'package:tudio_app/core/network/api_result.dart';
import 'package:tudio_app/features/authentication/domain/entities/auth_entities.dart';
import 'package:tudio_app/features/authentication/presentation/controllers/auth_controller.dart';
import 'package:tudio_app/features/notes/domain/entities/notes_entities.dart';
import 'package:tudio_app/features/notes/domain/repositories/notes_repository.dart';
import 'package:tudio_app/features/notes/presentation/controllers/notes_controller.dart';

class _MockNotesRepository extends Mock implements NotesRepository {}

class _TestAuthNotifier extends AuthController {
  @override
  AuthState build() => const AuthState(
    status: AuthLifecycleStatus.ready,
    accountId: 'student-a',
  );
}

class _DraftOwnerAuthNotifier extends AuthController {
  @override
  AuthState build() => const AuthState(
    status: AuthLifecycleStatus.ready,
    accountId: 'draft-student-1',
  );
}

void main() {
  test('rejects derivative owned by a different account', () async {
    final repo = _MockNotesRepository();
    when(
      () => repo.requestDerivative(
        noteId: 'n1',
        chapterId: 'c1',
        languageCode: 'ml',
        contentVersion: 'v1',
      ),
    ).thenAnswer(
      (_) async => ApiSuccess(
        PersonalizedPdfDerivative(
          derivativeId: 'd1',
          noteId: 'n1',
          ownerAccountId: 'student-b',
          chapterId: 'c1',
          languageCode: 'ml',
          contentVersion: 'v1',
          status: PdfDerivativeStatus.ready,
          totalPages: 5,
          authorizedUri: Uri.parse('https://media.tudio.example.com/d1.pdf'),
          watermarkLabel: 'STU-B',
        ),
      ),
    );

    final container = ProviderContainer(
      overrides: [
        authControllerProvider.overrideWith(_TestAuthNotifier.new),
        notesRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);

    final ok = await container
        .read(notesControllerProvider.notifier)
        .openNote(
          noteId: 'n1',
          chapterId: 'c1',
          languageCode: 'ml',
          contentVersion: 'v1',
        );

    expect(ok, isFalse);
    final state = container.read(notesControllerProvider);
    expect(state.derivative, isNull);
    expect(state.errorMessage, contains('does not match active account'));
  });

  test(
    'pending derivative does not fall back to unwatermarked original',
    () async {
      final repo = _MockNotesRepository();
      when(
        () => repo.requestDerivative(
          noteId: 'n1',
          chapterId: 'c1',
          languageCode: 'ml',
          contentVersion: 'v1',
        ),
      ).thenAnswer(
        (_) async => const ApiSuccess(
          PersonalizedPdfDerivative(
            derivativeId: 'd1',
            noteId: 'n1',
            ownerAccountId: 'student-a',
            chapterId: 'c1',
            languageCode: 'ml',
            contentVersion: 'v1',
            status: PdfDerivativeStatus.pending,
            totalPages: 5,
          ),
        ),
      );

      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(_TestAuthNotifier.new),
          notesRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      final ok = await container
          .read(notesControllerProvider.notifier)
          .openNote(
            noteId: 'n1',
            chapterId: 'c1',
            languageCode: 'ml',
            contentVersion: 'v1',
          );

      expect(ok, isFalse);
      expect(
        container.read(notesControllerProvider).derivative?.authorizedUri,
        isNull,
      );
    },
  );

  test('rapidly jumping to last page does not mark pages read; dwell >= 2s counts unique pages', () async {
    final t0 = DateTime.utc(2026, 12, 13, 10);
    final container = ProviderContainer(
      overrides: [
        authControllerProvider.overrideWith(_DraftOwnerAuthNotifier.new),
      ],
    );
    addTearDown(container.dispose);

    final notifier = container.read(notesControllerProvider.notifier);
    final opened = await notifier.openNote(
      noteId: 'n1',
      chapterId: 'c1',
      languageCode: 'ml',
      contentVersion: 'v1',
      nowUtc: t0,
    );
    expect(opened, isTrue);

    // Jump quickly (500ms) from page 1 to page 12 -> page 1 not counted.
    notifier.goToPage(12, nowUtc: t0.add(const Duration(milliseconds: 500)));
    await notifier.flushReadingProgress(
      nowUtc: t0.add(const Duration(milliseconds: 800)),
    );
    expect(container.read(notesControllerProvider).uniquePagesRead, 0);

    // Dwell 3 seconds on page 12 -> page 12 counted once.
    await notifier.flushReadingProgress(
      nowUtc: t0.add(const Duration(seconds: 4)),
    );
    expect(container.read(notesControllerProvider).uniquePagesRead, 1);
  });

  test(
    'notesRepositoryProvider rejects DraftNotesRepository in production',
    () {
      final prodConfig = AppConfig(
        environment: AppEnvironment.production,
        apiBaseUrl: 'https://api.tudio.example.com',
        apiVersionPrefix: '/api/v1',
        featureFlags: FeatureFlags.february2027Defaults(),
        enableVerboseLogging: false,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      );
      final container = ProviderContainer(
        overrides: [appConfigProvider.overrideWithValue(prodConfig)],
      );
      addTearDown(container.dispose);

      expect(
        () => container.read(notesRepositoryProvider),
        throwsA(isA<Object>()),
      );
    },
  );
}
