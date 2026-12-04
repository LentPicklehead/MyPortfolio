import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/portfolio_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import 'status_badge.dart';
import 'theme_toggle_switch.dart';

class PortfolioDrawer extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const PortfolioDrawer({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Drawer(
      backgroundColor: colors.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '<',
                                style: GoogleFonts.firaCode(
                                  color: colors.cyan,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'PhilHope',
                                style: GoogleFonts.spaceGrotesk(
                                  color: colors.textPrimary,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '.dev />',
                                style: GoogleFonts.firaCode(
                                  color: colors.cyan,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close_rounded, color: colors.textSecondary),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    PortfolioData.title,
                    style: GoogleFonts.inter(
                      color: colors.cyan,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const StatusBadge(
                    label: 'Available for full-time roles',
                  ),
                ],
              ),
            ),

            Divider(color: colors.border, height: 1),

            // Navigation items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                children: [
                  _DrawerItem(
                    icon: FontAwesomeIcons.house,
                    label: 'Home',
                    isSelected: selectedIndex == 0,
                    onTap: () {
                      Navigator.pop(context);
                      onTabSelected(0);
                    },
                  ),
                  _DrawerItem(
                    icon: FontAwesomeIcons.laptopCode,
                    label: 'Projects',
                    isSelected: selectedIndex == 1,
                    onTap: () {
                      Navigator.pop(context);
                      onTabSelected(1);
                    },
                  ),
                  _DrawerItem(
                    icon: FontAwesomeIcons.fileLines,
                    label: 'CV & Experience',
                    isSelected: selectedIndex == 2,
                    onTap: () {
                      Navigator.pop(context);
                      onTabSelected(2);
                    },
                  ),
                  _DrawerItem(
                    icon: FontAwesomeIcons.bookOpen,
                    label: 'Dev Diary',
                    isSelected: selectedIndex == 3,
                    onTap: () {
                      Navigator.pop(context);
                      onTabSelected(3);
                    },
                  ),
                  _DrawerItem(
                    icon: FontAwesomeIcons.envelope,
                    label: 'Contact',
                    isSelected: selectedIndex == 4,
                    onTap: () {
                      Navigator.pop(context);
                      onTabSelected(4);
                    },
                  ),
                ],
              ),
            ),

            // Dark/Light Mode Toggle positioned just above the divider & social links
            ThemeToggleSwitch(
              isDarkMode: isDarkMode,
              onChanged: onThemeChanged,
              showLabel: true,
            ),

            Divider(color: colors.border, height: 1),

            // Footer Socials
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: FaIcon(FontAwesomeIcons.github, size: 20, color: colors.textSecondary),
                    onPressed: () => UrlHelper.openUrl(PortfolioData.github),
                  ),
                  IconButton(
                    icon: FaIcon(FontAwesomeIcons.linkedinIn, size: 20, color: colors.textSecondary),
                    onPressed: () => UrlHelper.openUrl(PortfolioData.linkedin),
                  ),
                  IconButton(
                    icon: FaIcon(FontAwesomeIcons.solidEnvelope, size: 20, color: colors.textSecondary),
                    onPressed: () => UrlHelper.sendEmail(toEmail: PortfolioData.email),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final FaIconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? colors.cyan.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isSelected
            ? Border.all(color: colors.cyan.withValues(alpha: 0.3))
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          leading: FaIcon(
            icon,
            size: 18,
            color: isSelected ? colors.cyan : colors.textSecondary,
          ),
          title: Text(
            label,
            style: GoogleFonts.spaceGrotesk(
              color: isSelected ? colors.cyan : colors.textPrimary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 16,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
