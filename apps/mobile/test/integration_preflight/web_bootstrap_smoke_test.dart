@TestOn('vm')
library;

import 'package:app_shared_flutter/app_shared_flutter.dart';
import 'package:flutter_bloc_app/app/app_scope.dart';
import 'package:flutter_bloc_app/app/router/app_routes.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../integration_test/test_harness.dart';
import '../../integration_test/test_harness_log_filtering.dart'
    as test_harness_log_filtering;
import '../../integration_test/test_helpers_bridge.dart' as test_helpers;

void main() {
  final List<AppLogEntry> unexpectedLogs = <AppLogEntry>[];

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await test_helpers.setupHiveForTesting();
  });

  setUp(() {
    // fontsChange is platform→framework. Outbound mocks do not intercept it.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMessageHandler(SystemChannels.system.name, (
          ByteData? message,
        ) async {
          final Object? decoded = SystemChannels.system.codec.decodeMessage(
            message,
          );
          if (decoded is Map<String, dynamic> &&
              decoded['type'] == 'fontsChange') {
            return SystemChannels.system.codec.encodeMessage(null);
          }
          if (decoded != null) {
            await WidgetsBinding.instance.handleSystemMessage(decoded);
          }
          return SystemChannels.system.codec.encodeMessage(null);
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMessageHandler(SystemChannels.system.name, null);
  });

  void installLogObserver() {
    unexpectedLogs.clear();
    AppLogger.observer = (entry) {
      if (test_harness_log_filtering.isUnexpectedIntegrationLog(
        entry,
        isWeb: true,
      )) {
        unexpectedLogs.add(entry);
      }
    };
  }

  Future<void> clearLogObserverAndDeps() async {
    AppLogger.observer = null;
    final String details = unexpectedLogs
        .map(test_harness_log_filtering.formatIntegrationLogEntry)
        .join('\n');
    unexpectedLogs.clear();
    await tearDownIntegrationTestDependencies();
    if (details.isNotEmpty) {
      fail(
        'Unexpected warning/error logs during web bootstrap preflight:\n$details',
      );
    }
  }

  Future<void> runWebBootstrapCase(
    WidgetTester tester,
    Future<void> Function() body,
  ) async {
    try {
      await body();
    } finally {
      // Drain pending frame callbacks before DI teardown (Flutter 3.47+ system-font
      // relayout can otherwise trip "animation still running" after dispose).
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
      final SchedulerBinding scheduler = SchedulerBinding.instance;
      for (var i = 0; i < 30 && scheduler.transientCallbackCount > 0; i++) {
        await tester.pump();
      }
      await postTestCleanupPumps(tester);
    }
  }

  group('web bootstrap smoke', () {
    setUp(() async {
      installLogObserver();
      await configureIntegrationTestDependencies();
    });

    tearDown(clearLogObserverAndDeps);

    testWidgets('launches home screen through web bootstrap path', (
      tester,
    ) async {
      await runWebBootstrapCase(tester, () async {
        await launchTestApp(tester);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions during home launch.',
        );

        expect(find.text('Home'), findsOneWidget);
        expect(find.byType(MaterialApp), findsOneWidget);
        await pumpUntilFound(tester, find.text('0'));
        expect(find.text('0'), findsWidgets);

        // Mirror the high-signal half of `registerAppLaunchIntegrationFlow` on web.
        final Finder incrementButton = find
            .widgetWithIcon(FloatingActionButton, Icons.add)
            .first;
        await tapAndPump(tester, incrementButton);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after increment.',
        );
        await pumpUntilFound(tester, find.text('1'));
        expect(find.text('1'), findsWidgets);

        final Finder decrementButton = find
            .widgetWithIcon(FloatingActionButton, Icons.remove)
            .first;
        await tapAndPump(tester, decrementButton);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after decrement.',
        );
        await pumpUntilFound(tester, find.text('0'));
        expect(find.text('0'), findsWidgets);
      });
    });

    testWidgets('opens native platform showcase from Example on web', (
      tester,
    ) async {
      await runWebBootstrapCase(tester, () async {
        await launchTestApp(tester);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions during launch.',
        );

        await pumpUntilFound(tester, find.byTooltip('Open example page'));
        await tapAndPump(tester, find.byTooltip('Open example page'));
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after opening Example.',
        );
        await pumpUntilFound(tester, find.text('Feature demos'));

        final Finder showcaseButton = find.byKey(
          const ValueKey('example-native-platform-showcase-button'),
        );
        await tester.scrollUntilVisible(
          showcaseButton,
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tapAndPump(tester, showcaseButton);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after opening showcase.',
        );
        await pumpUntilFound(
          tester,
          find.byKey(const ValueKey('native-platform-showcase-summary')),
        );

        expect(find.text('Native platform showcase'), findsWidgets);
        expect(find.text('Runtime platform'), findsOneWidget);
        expect(find.text('UI family'), findsOneWidget);

        final Finder securitySection = find.byKey(
          const ValueKey('native-security-showcase-section'),
        );
        await tester.scrollUntilVisible(
          securitySection,
          300,
          scrollable: find.byType(Scrollable).last,
        );
        expect(securitySection, findsOneWidget);

        Future<void> tapSecurityRun(String key) async {
          final Finder button = find.byKey(ValueKey(key));
          await tester.scrollUntilVisible(
            button,
            300,
            scrollable: find.byType(Scrollable).last,
          );
          await tester.ensureVisible(button);
          await tester.pumpAndSettle();
          await tester.tap(button);
          await tester.pump(const Duration(milliseconds: 500));
          await tester.pumpAndSettle(const Duration(seconds: 3));
        }

        await tapSecurityRun('native-security-run-crypto');
        await pumpUntilFound(
          tester,
          find.byKey(const ValueKey('native-security-outcome-p256-ready')),
        );
        await tapSecurityRun('native-security-run-aes');
        await pumpUntilFound(
          tester,
          find.byKey(const ValueKey('native-security-outcome-aes-ready')),
        );
        await tapSecurityRun('native-security-run-storage');
        await pumpUntilFound(
          tester,
          find.byKey(const ValueKey('native-security-outcome-storage-ready')),
        );

        final Finder interopSwift = find.byKey(
          const ValueKey('native-platform-showcase-interop-swift'),
        );
        await tester.scrollUntilVisible(
          interopSwift,
          300,
          scrollable: find.byType(Scrollable).last,
        );
        expect(interopSwift, findsOneWidget);
        expect(
          find.byKey(const ValueKey('native-platform-showcase-interop-kotlin')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('native-platform-showcase-interop-cpp')),
          findsOneWidget,
        );
        final Finder lessonZero = find.byKey(
          const ValueKey('native-platform-showcase-lesson-0'),
        );
        await tester.scrollUntilVisible(
          lessonZero,
          300,
          scrollable: find.byType(Scrollable).last,
        );
        expect(lessonZero, findsOneWidget);
      });
    });

    testWidgets('opens staff app demo shell on web after sign-in', (
      tester,
    ) async {
      await runWebBootstrapCase(tester, () async {
        await launchTestApp(tester, ensureSignedIn: true);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions during signed-in launch.',
        );

        tester
            .widget<AppScope>(find.byType(AppScope))
            .router
            .go(AppRoutes.staffAppDemoPath);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after routing to staff demo.',
        );
        await pumpUntilFound(
          tester,
          find.text('Home'),
          timeout: const Duration(seconds: 15),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after staff demo settle.',
        );

        expect(find.text('Staff demo'), findsWidgets);
        expect(find.text('0', skipOffstage: true), findsNothing);
      });
    });

    testWidgets('opens case study demo home on web after sign-in', (
      tester,
    ) async {
      await runWebBootstrapCase(tester, () async {
        await launchTestApp(tester, ensureSignedIn: true);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions during signed-in launch.',
        );

        tester
            .widget<AppScope>(find.byType(AppScope))
            .router
            .go(AppRoutes.caseStudyDemoPath);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          tester.takeException(),
          isNull,
          reason:
              'No layout/runtime exceptions after routing to case study demo.',
        );
        await pumpUntilFound(
          tester,
          find.text('Case study demo'),
          timeout: const Duration(seconds: 15),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after case study demo settle.',
        );

        expect(find.text('Home', skipOffstage: true), findsNothing);
      });
    });
  });

  // Gallery fake must be registered in setUp only — a second
  // configureIntegrationTestDependencies() in the test body hangs Chrome.
  group('web bootstrap smoke (camera gallery override)', () {
    setUp(() async {
      installLogObserver();
      await configureIntegrationTestDependencies(
        overrideCameraGalleryRepository: true,
      );
    });

    tearDown(clearLogObserverAndDeps);

    testWidgets('opens Camera & Gallery from Example on web', (tester) async {
      await runWebBootstrapCase(tester, () async {
        await launchTestApp(tester);
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions during launch.',
        );

        await pumpUntilFound(tester, find.byTooltip('Open example page'));
        await tapAndPump(tester, find.byTooltip('Open example page'));
        expect(
          tester.takeException(),
          isNull,
          reason: 'No layout/runtime exceptions after opening Example.',
        );
        await pumpUntilFound(tester, find.text('Feature demos'));

        final Finder cameraGalleryButton = find.byKey(
          const ValueKey('example-camera-gallery-button'),
        );
        await tester.scrollUntilVisible(
          cameraGalleryButton,
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tapAndPump(tester, cameraGalleryButton);
        expect(
          tester.takeException(),
          isNull,
          reason:
              'No layout/runtime exceptions after opening Camera & Gallery.',
        );
        await pumpUntilFound(tester, find.text('Camera & Gallery'));
        expect(find.text('Take photo'), findsOneWidget);
        expect(find.text('Pick from gallery'), findsOneWidget);

        await tapAndPump(tester, find.text('Pick from gallery'));
        await pumpUntilFound(
          tester,
          find.byKey(const ValueKey('camera-gallery-processing-controls')),
        );
        expect(find.text('On-device processing'), findsOneWidget);
        expect(find.text('Grayscale'), findsOneWidget);
      });
    });
  });
}
