import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/UI/components/frosted_nav_bar.dart';
import 'package:my_portfolio/main.dart';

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
}
