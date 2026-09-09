import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';

class FrostedNavBar extends StatelessWidget implements PreferredSizeWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const FrostedNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showMobileNav = screenWidth < 850;
    final showSocialIcons = screenWidth >= 1320;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            height: 72,
            padding: EdgeInsets.symmetric(horizontal: showMobileNav ? 16 : 24),
            decoration: BoxDecoration(
              color: AppColors.background.withValues(alpha: 0.8),
              border: const Border(
                bottom: BorderSide(color: AppColors.border, width: 1),
              ),
            ),
            child: Row(
              children: [
                // Logo
                InkWell(
                  onTap: () => onTabSelected(0),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '<',
                          style: GoogleFonts.firaCode(
                            color: AppColors.cyan,
                            fontSize: showMobileNav ? 17 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'PhilHope',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.textPrimary,
                            fontSize: showMobileNav ? 17 : 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          '.dev />',
                          style: GoogleFonts.firaCode(
                            color: AppColors.cyan,
                            fontSize: showMobileNav ? 17 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                if (!showMobileNav)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _NavTab(
                        label: 'Home',
                        isSelected: selectedIndex == 0,
                        onTap: () => onTabSelected(0),
                      ),
                      _NavTab(
                        label: 'Projects',
                        isSelected: selectedIndex == 1,
                        onTap: () => onTabSelected(1),
                      ),
                      _NavTab(
                        label: screenWidth < 1050 ? 'CV' : 'CV & Experience',
                        isSelected: selectedIndex == 2,
                        onTap: () => onTabSelected(2),
                      ),
                      _NavTab(
                        label: 'Contact',
                        isSelected: selectedIndex == 3,
                        onTap: () => onTabSelected(3),
                      ),
                      if (showSocialIcons) ...[
                        const SizedBox(width: 8),
                        const SizedBox(
                          height: 24,
                          child: VerticalDivider(
                            color: AppColors.border,
                            width: 20,
                          ),
                        ),
                        IconButton(
                          tooltip: 'GitHub Profile',
                          icon: const FaIcon(
                            FontAwesomeIcons.github,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                          hoverColor: AppColors.cyan.withValues(alpha: 0.1),
                          onPressed: () =>
                              UrlHelper.openUrl(PortfolioData.github),
                        ),
                        IconButton(
                          tooltip: 'LinkedIn Profile',
                          icon: const FaIcon(
                            FontAwesomeIcons.linkedinIn,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                          hoverColor: AppColors.cyan.withValues(alpha: 0.1),
                          onPressed: () =>
                              UrlHelper.openUrl(PortfolioData.linkedin),
                        ),
                      ],
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.cyan,
                          side: const BorderSide(
                            color: AppColors.cyan,
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => onTabSelected(3),
                        icon: const Icon(Icons.send_rounded, size: 14),
                        label: Text(
                          "Let's Talk",
                          style: GoogleFonts.spaceGrotesk(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  // Mobile Hamburger
                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(
                        Icons.menu_rounded,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavTab extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_NavTab> createState() => _NavTabState();
}

class _NavTabState extends State<_NavTab> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final activeColor = widget.isSelected
        ? AppColors.cyan
        : (_isHovered ? AppColors.textPrimary : AppColors.textSecondary);

    return InkWell(
      onTap: widget.onTap,
      onHover: (hovered) => setState(() => _isHovered = hovered),
      mouseCursor: SystemMouseCursors.click,
      borderRadius: BorderRadius.circular(8),
      hoverColor: Colors.transparent,
      splashColor: AppColors.cyan.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label,
              style: GoogleFonts.spaceGrotesk(
                color: activeColor,
                fontSize: 14,
                fontWeight: widget.isSelected
                    ? FontWeight.bold
                    : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2,
              width: widget.isSelected ? 20 : 0,
              decoration: BoxDecoration(
                color: AppColors.cyan,
                borderRadius: BorderRadius.circular(2),
                boxShadow: widget.isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.cyan.withValues(alpha: 0.8),
                          blurRadius: 6,
                        ),
                      ]
                    : [],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
