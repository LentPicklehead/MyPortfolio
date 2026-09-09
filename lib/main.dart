import 'dart:async';
import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'theme/app_theme.dart';
import 'UI/components/frosted_nav_bar.dart';
import 'UI/components/portfolio_drawer.dart';
import 'UI/pages/contact_page.dart';
import 'UI/pages/cv_page.dart';
import 'UI/pages/home_page.dart';
import 'UI/pages/projects_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirestoreService.initializeFirebase();
  unawaited(AuthService().signInAnonymously());
  runApp(const PhilHopePortfolioApp());
}

class PhilHopePortfolioApp extends StatelessWidget {
  const PhilHopePortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phil Hope | Full Stack Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const PortfolioShell(),
    );
  }
}

class PortfolioShell extends StatefulWidget {
  const PortfolioShell({super.key});

  @override
  State<PortfolioShell> createState() => _PortfolioShellState();
}

class _PortfolioShellState extends State<PortfolioShell> {
  int _selectedIndex = 0;

  void _onTabSelected(int index) {
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(onNavigate: _onTabSelected),
      const ProjectsPage(title: 'Projects'),
      const CVPage(title: 'CV & Experience'),
      const ContactPage(title: 'Contact'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: FrostedNavBar(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
      ),
      drawer: PortfolioDrawer(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey<int>(_selectedIndex),
          child: pages[_selectedIndex],
        ),
      ),
    );
  }
}
