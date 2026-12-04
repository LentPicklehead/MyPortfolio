import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/UI/components/frosted_nav_bar.dart';
import 'package:my_portfolio/UI/components/theme_toggle_switch.dart';
import 'package:my_portfolio/data/blog_data.dart';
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

    // Tap Dev Diary tab in navbar
    await tester.tap(find.descendant(
      of: find.byType(FrostedNavBar),
      matching: find.text('Dev Diary'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Dev Diary'), findsWidgets);
    expect(find.text('Reflective Journal'.toUpperCase()), findsWidgets);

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
      analyticsService.logPortfolioTab(4),
      completes,
    );
    await expectLater(
      analyticsService.logEvent(name: 'test_event', parameters: {'test': 'true'}),
      completes,
    );
  });

  testWidgets('Dev Diary renders 10-20 posts, filters cleanly, opens modal on desktop and fullscreen on mobile', (WidgetTester tester) async {
    // 1. Desktop modal behaviour
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PhilHopePortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.descendant(
      of: find.byType(FrostedNavBar),
      matching: find.text('Dev Diary'),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Verify 10-20 blog posts exist in BlogData with non-empty published dates
    expect(BlogData.posts.length, inInclusiveRange(10, 20));
    for (final post in BlogData.posts) {
      expect(post.publishedDate, isNotEmpty);
    }

    // Allow post-frame scroll metrics & AnimatedSize to settle on desktop
    await tester.pump(const Duration(milliseconds: 300));
    // Tags row overflows on desktop and shows right scroll chevron
    expect(find.byIcon(Icons.chevron_right_rounded), findsWidgets);

    // Select one category AND multiple tags simultaneously
    final categoryChip = find.widgetWithText(ChoiceChip, 'ICT & AI Trends');
    await tester.ensureVisible(categoryChip);
    await tester.pump();
    await tester.tap(categoryChip);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final aiTagChip = find.widgetWithText(FilterChip, '#AI & LLMs');
    await tester.ensureVisible(aiTagChip);
    await tester.pump();
    await tester.tap(aiTagChip);
    await tester.pump();

    final securityTagChip = find.widgetWithText(FilterChip, '#Security');
    await tester.ensureVisible(securityTagChip);
    await tester.pump();
    await tester.tap(securityTagChip);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.widget<FilterChip>(aiTagChip).selected, isTrue);
    expect(tester.widget<FilterChip>(securityTagChip).selected, isTrue);

    // Open a blog entry card -> desktop modal opens with close button
    final readEntryFinder = find.text('Read Article').first;
    await tester.ensureVisible(readEntryFinder);
    await tester.pump(const Duration(milliseconds: 850));
    await Scrollable.ensureVisible(
      tester.element(readEntryFinder),
      alignment: 0.5,
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(readEntryFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Back to Dev Diary'), findsOneWidget);
    expect(find.text('Supporting Artefacts & Employability Relevance'), findsNothing);
    expect(find.byIcon(Icons.close_rounded), findsWidgets);

    // Close modal via top-right close button
    await tester.tap(find.byIcon(Icons.close_rounded).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Back to Dev Diary'), findsNothing);

    // 2. Mobile fullscreen reader + drawer Dev Diary link before Contact
    tester.view.physicalSize = const Size(390, 844);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final devDiaryDrawer = tester.getTopLeft(find.text('Dev Diary').last);
    final contactDrawer = tester.getTopLeft(find.text('Contact').last);
    expect(devDiaryDrawer.dy, lessThan(contactDrawer.dy));

    await tester.tap(find.text('Dev Diary').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // Open a blog entry on mobile -> fullscreen reader with top-right close button
    final mobileReadEntry = find.text('Read Article').first;
    await Scrollable.ensureVisible(
      tester.element(mobileReadEntry),
      alignment: 0.5,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 850));
    await tester.tap(mobileReadEntry);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Back to Dev Diary'), findsOneWidget);
    final closePos = tester.getTopRight(find.byIcon(Icons.close_rounded).first);
    expect(closePos.dx, greaterThan(300));

    await tester.tap(find.byIcon(Icons.close_rounded).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Back to Dev Diary'), findsNothing);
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
