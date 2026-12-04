import 'dart:async';
import 'package:flutter/material.dart';
import 'data/blog_data.dart';
import 'services/analytics_service.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'theme/app_theme.dart';
import 'UI/components/frosted_nav_bar.dart';
import 'UI/components/portfolio_drawer.dart';
import 'UI/pages/contact_page.dart';
import 'UI/pages/cv_page.dart';
import 'UI/pages/dev_diary_page.dart';
import 'UI/pages/home_page.dart';
import 'UI/pages/projects_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirestoreService.initializeFirebase();
  unawaited(AuthService().signInAnonymously());
  runApp(const PhilHopePortfolioApp());
}

class PhilHopePortfolioApp extends StatefulWidget {
  const PhilHopePortfolioApp({super.key});

  @override
  State<PhilHopePortfolioApp> createState() => _PhilHopePortfolioAppState();
}

class _PhilHopePortfolioAppState extends State<PhilHopePortfolioApp> {
  // Defaults to the browser / OS preference (prefers-color-scheme).
  ThemeMode _themeMode = ThemeMode.system;

  void _setDarkMode(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final observer = AnalyticsService().observer;
    return MaterialApp(
      title: 'Phil Hope | Full Stack Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      themeAnimationDuration: const Duration(milliseconds: 280),
      themeAnimationCurve: Curves.easeOutCubic,
      navigatorObservers: [
        ?observer,
      ],
      home: PortfolioShell(
        onThemeChanged: _setDarkMode,
      ),
    );
  }
}

class PortfolioShell extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;

  const PortfolioShell({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<PortfolioShell> createState() => _PortfolioShellState();
}

class _PortfolioShellState extends State<PortfolioShell> {
  int _selectedIndex = 0;
  int _previousIndex = 0;
  bool _didPrecacheBlogImages = false;

  @override
  void initState() {
    super.initState();
    // Track initial screen view
    AnalyticsService().logPortfolioTab(_selectedIndex);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didPrecacheBlogImages) {
      _didPrecacheBlogImages = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        for (final post in BlogData.posts) {
          unawaited(
            precacheImage(AssetImage(post.imageAsset), context).catchError((_) {}),
          );
        }
      });
    }
  }

  void _onTabSelected(int index) {
    if (_selectedIndex != index) {
      setState(() {
        _previousIndex = _selectedIndex;
        _selectedIndex = index;
      });
      // Track screen view on tab switch
      AnalyticsService().logPortfolioTab(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDarkMode = context.isDarkMode;

    final pages = <Widget>[
      HomePage(onNavigate: _onTabSelected),
      const ProjectsPage(title: 'Projects'),
      const CVPage(title: 'CV & Experience'),
      const DevDiaryPage(title: 'Dev Diary'),
      const ContactPage(title: 'Contact'),
    ];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: FrostedNavBar(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
        isDarkMode: isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      drawer: PortfolioDrawer(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
        isDarkMode: isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 340),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (Widget child, Animation<double> animation) {
          final isIncoming = child.key == ValueKey<int>(_selectedIndex);
          final direction = _selectedIndex >= _previousIndex ? 1.0 : -1.0;
          final beginOffset = isIncoming
              ? Offset(0.04 * direction, 0.0)
              : Offset(-0.04 * direction, 0.0);

          final slideAnimation = Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(animation);

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: slideAnimation,
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: pages[_selectedIndex],
        ),
      ),
    );
  }
}
