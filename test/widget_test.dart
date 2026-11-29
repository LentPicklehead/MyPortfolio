import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/UI/components/frosted_nav_bar.dart';
import 'package:my_portfolio/UI/components/theme_toggle_switch.dart';
import 'package:my_portfolio/main.dart';
import 'package:my_portfolio/services/analytics_service.dart';
import 'package:my_portfolio/theme/app_theme.dart';

void main() {
  testWidgets('Portfolio app smoke test on desktop viewport', (WidgetTester tester) async {
    // Set a typical desktop browser viewport
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify branding and core sections render
    expect(find.text('PhilHope'), findsWidgets);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Projects'), findsWidgets);
  });

  testWidgets('Portfolio app smoke test on mobile viewport', (WidgetTester tester) async {
    // Set a typical mobile browser viewport
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify branding renders on mobile
    expect(find.text('PhilHope'), findsWidgets);
  });

  testWidgets('Portfolio app smoke test on iPad / Tablet viewport', (WidgetTester tester) async {
    // Set an iPad portrait viewport
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('PhilHope'), findsWidgets);
    expect(find.text('phil@brisbane: ~ (fullstack)'), findsWidgets);
  });

  testWidgets('Navigate through all tabs on desktop without errors', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(seconds: 2));

    // Tap Projects tab in navbar
    await tester.tap(find.descendant(
      of: find.byType(FrostedNavBar),
      matching: find.text('Projects'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Projects & Production Systems'), findsWidgets);

    // Tap CV tab in navbar
    await tester.tap(find.descendant(
      of: find.byType(FrostedNavBar),
      matching: find.text('CV & Experience'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Curriculum Vitae'), findsWidgets);

    // Tap Contact tab in navbar
    await tester.tap(find.descendant(
      of: find.byType(FrostedNavBar),
      matching: find.text('Contact'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text("Let's Start a Conversation"), findsWidgets);
  });

  testWidgets('CV & Experience page renders smoothly on mobile viewport', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Open Drawer
    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Tap CV & Experience in drawer
    await tester.tap(find.text('CV & Experience'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify CV page rendered
    expect(find.text('Curriculum Vitae'), findsWidgets);
    expect(find.text('Work Experience'), findsWidgets);
    expect(find.text('Education & Credentials'), findsWidgets);
  });

  test('AnalyticsService behaves safely when uninitialized in tests', () async {
    final analyticsService = AnalyticsService();
    expect(analyticsService.isInitialized, isFalse);
    expect(analyticsService.observer, isNull);

    // Calling logging methods should not throw any exceptions
    await expectLater(
      analyticsService.logScreenView(screenName: 'TestScreen'),
      completes,
    );
    await expectLater(
      analyticsService.logPortfolioTab(0),
      completes,
    );
    await expectLater(
      analyticsService.logPortfolioTab(1),
      completes,
    );
    await expectLater(
      analyticsService.logPortfolioTab(2),
      completes,
    );
    await expectLater(
      analyticsService.logPortfolioTab(3),
      completes,
    );
    await expectLater(
      analyticsService.logEvent(name: 'test_event', parameters: {'test': 'true'}),
      completes,
    );
  });

  testWidgets('Theme defaults to system preference and toggles in desktop AppBar', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Defaults to light mode matching system preference
    Scaffold scaffold = tester.widget(find.byType(Scaffold));
    expect(scaffold.backgroundColor, equals(AppColorPalette.light.background));

    // Toggle to dark mode via AppBar switch
    await tester.tap(find.byType(ThemeToggleSwitch));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    scaffold = tester.widget(find.byType(Scaffold));
    expect(scaffold.backgroundColor, equals(AppColorPalette.dark.background));
  });

  testWidgets('Theme toggle works in mobile Drawer and Projects filter transitions cleanly', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Open mobile drawer
    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Verify Dark Mode label and toggle inside drawer
    expect(find.text('Dark Mode'), findsOneWidget);
    await tester.tap(find.text('Dark Mode'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Light Mode'), findsOneWidget);

    // Navigate to Projects and allow post-frame scroll metrics + AnimatedSize to settle
    await tester.tap(find.text('Projects'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 300));

    // Verify mobile category filter scroll arrows appear/disappear as expected
    expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left_rounded), findsNothing);

    // Tap right arrow to scroll categories right -> left arrow should now appear
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byIcon(Icons.chevron_left_rounded), findsOneWidget);

    // Scroll back left so 'Full Stack' chip is visible, then tap it
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byIcon(Icons.chevron_left_rounded), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Full Stack'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Projects & Production Systems'), findsWidgets);
  });
}
