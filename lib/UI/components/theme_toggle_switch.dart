import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

/// A sleek dark/light mode radio-toggle switch with sun/moon icon indicator.
class ThemeToggleSwitch extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;
  final bool showLabel;

  const ThemeToggleSwitch({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final toggle = Tooltip(
      message: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
      child: Semantics(
        toggled: isDarkMode,
        label: isDarkMode ? 'Dark mode enabled' : 'Light mode enabled',
        button: true,
        child: InkWell(
          onTap: () => onChanged(!isDarkMode),
          borderRadius: BorderRadius.circular(20),
          mouseCursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            width: 56,
            height: 30,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: colors.cyan.withValues(alpha: 0.55),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.cyan.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Background subtle icons
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Icon(
                      Icons.light_mode_rounded,
                      size: 13,
                      color: isDarkMode
                          ? colors.textMuted.withValues(alpha: 0.6)
                          : Colors.transparent,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: Icon(
                      Icons.dark_mode_rounded,
                      size: 13,
                      color: isDarkMode
                          ? Colors.transparent
                          : colors.textMuted.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                // Sliding radio thumb
                AnimatedAlign(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  alignment: isDarkMode
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: colors.cyan,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colors.cyan.withValues(alpha: 0.4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Icon(
                      isDarkMode
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      size: 13,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (!showLabel) {
      return toggle;
    }

    return InkWell(
      onTap: () => onChanged(!isDarkMode),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isDarkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  size: 18,
                  color: colors.cyan,
                ),
                const SizedBox(width: 12),
                Text(
                  isDarkMode ? 'Dark Mode' : 'Light Mode',
                  style: GoogleFonts.spaceGrotesk(
                    color: colors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            IgnorePointer(child: toggle),
          ],
        ),
      ),
    );
  }
}
