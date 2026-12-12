import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tudio_app/app/app.dart';
import 'package:tudio_app/app/router/app_router.dart';
import 'package:tudio_app/app/router/route_guards.dart';
import 'package:tudio_app/app/router/route_names.dart';

class _SignedInGuardNotifier extends RouteGuardNotifier {
  @override
  RouteGuardState build() => const RouteGuardState(
    authStatus: AuthSessionStatus.authenticated,
    onboardingStatus: OnboardingStatus.completed,
    entitlementStatus: EntitlementStatus.granted,
  );
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Student five-tab shell navigation integration smoke test', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        routeGuardStateProvider.overrideWith(_SignedInGuardNotifier.new),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const TudioApp()),
    );
    await tester.pumpAndSettle();

    container.read(appRouterProvider).go(RoutePaths.home);
    await tester.pumpAndSettle();
    expect(find.text('Home Dashboard'), findsOneWidget);
  });
}
