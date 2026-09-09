import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
import '../components/section_header.dart';
import '../components/status_badge.dart';
import '../components/tech_chip.dart';

class HomePage extends StatelessWidget {
  final Function(int) onNavigate;

  const HomePage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: MaxWidthContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO SECTION
            _buildHero(context),

            const SizedBox(height: 64),

            // METRICS STRIP
            _buildMetricsStrip(context),

            const SizedBox(height: 80),

            // TECH STACK SECTION
            _buildTechStackSection(context),

            const SizedBox(height: 80),

            // FEATURED WORK PREVIEW
            _buildFeaturedWork(context),

            const SizedBox(height: 80),

            // CALL TO ACTION
            _buildCallToAction(context),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatusBadge(
          label: isMobile
              ? 'Available for full-time roles'
              : 'Available for full-time roles • Brisbane, AU / Remote',
          onTap: () => onNavigate(3),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 24),

        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              "Hi, I'm ",
              style: GoogleFonts.spaceGrotesk(
                fontSize: isMobile ? 32 : 44,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                letterSpacing: -1,
              ),
            ),
            Text(
              PortfolioData.name,
              style: GoogleFonts.spaceGrotesk(
                fontSize: isMobile ? 32 : 44,
                fontWeight: FontWeight.bold,
                color: AppColors.cyan,
                letterSpacing: -1,
              ),
            ),
          ],
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),

        const SizedBox(height: 12),

        // Animated Rotating Titles
        SizedBox(
          height: isMobile ? 40 : 48,
          child: Row(
            children: [
              Text(
                "> ",
                style: GoogleFonts.firaCode(
                  fontSize: isMobile ? 20 : 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.sky,
                ),
              ),
              Expanded(
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    TypewriterAnimatedText(
                      'Full Stack Developer',
                      textStyle: GoogleFonts.spaceGrotesk(
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sky,
                      ),
                      speed: const Duration(milliseconds: 70),
                    ),
                    TypewriterAnimatedText(
                      '.NET & Angular Architect',
                      textStyle: GoogleFonts.spaceGrotesk(
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sky,
                      ),
                      speed: const Duration(milliseconds: 70),
                    ),
                    TypewriterAnimatedText(
                      'Flutter & Web Specialist',
                      textStyle: GoogleFonts.spaceGrotesk(
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sky,
                      ),
                      speed: const Duration(milliseconds: 70),
                    ),
                    TypewriterAnimatedText(
                      'Cloud & DevOps Engineer',
                      textStyle: GoogleFonts.spaceGrotesk(
                        fontSize: isMobile ? 20 : 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sky,
                      ),
                      speed: const Duration(milliseconds: 70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 300.ms, duration: 600.ms),

        const SizedBox(height: 20),

        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Text(
            PortfolioData.heroBio,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ).animate().fadeIn(delay: 400.ms, duration: 600.ms),

        const SizedBox(height: 32),

        // Action Buttons
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cyan,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              onPressed: () => onNavigate(1),
              icon: const Icon(Icons.rocket_launch_rounded, size: 18),
              label: Text(
                'Explore Projects',
                style: GoogleFonts.spaceGrotesk(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textPrimary,
                side: const BorderSide(color: AppColors.borderLight, width: 1.5),
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => onNavigate(3),
              icon: const Icon(Icons.mail_outline_rounded, size: 18),
              label: Text(
                'Get In Touch',
                style: GoogleFonts.spaceGrotesk(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
              onPressed: () => onNavigate(2),
              icon: const Icon(Icons.article_outlined, size: 18),
              label: Text(
                'Read CV',
                style: GoogleFonts.spaceGrotesk(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ).animate().fadeIn(delay: 500.ms, duration: 600.ms),
      ],
    );

    final rightTerminalCard = HoverCard(
      borderColor: AppColors.sky,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Terminal Window Dots
          Row(
            children: [
              Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFFF59E0B), shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Container(width: 10, height: 10, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle)),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'phil@brisbane: ~ (fullstack)',
                  style: GoogleFonts.firaCode(
                    color: AppColors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 16),

          _buildTerminalRow('Role', 'Full Stack Software Engineer', AppColors.cyan),
          _buildTerminalRow('Specialty', 'Angular, Flutter, .NET, React', AppColors.sky),
          _buildTerminalRow('Cloud', 'Azure, Firebase, DevOps, Logic Apps', AppColors.indigo),
          _buildTerminalRow('Education', 'BIT (SW Dev) • USQ (GPA 6.56)', AppColors.emerald),
          _buildTerminalRow('Accolade', 'Graduate of the Year • TAFE QLD', AppColors.amber),
          _buildTerminalRow('Roots', '8 Years Hardware Technician', AppColors.textPrimary),
          _buildTerminalRow('Status', 'Open to Full-Time Roles', AppColors.emerald),

          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '\$ echo "Scalable code that delivers impact"',
                    softWrap: true,
                    style: GoogleFonts.firaCode(
                      color: AppColors.cyan,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 350.ms, duration: 600.ms).slideX(begin: 0.1, end: 0);

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          leftColumn,
          const SizedBox(height: 40),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: rightTerminalCard,
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 7, child: leftColumn),
        const SizedBox(width: 48),
        Expanded(flex: 5, child: rightTerminalCard),
      ],
    );
  }

  Widget _buildTerminalRow(String label, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              '$label:',
              style: GoogleFonts.firaCode(
                color: AppColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.firaCode(
                color: valueColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsStrip(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    final metrics = [
      {'val': '6+ Years', 'label': 'Software Engineering'},
      {'val': '8 Years', 'label': 'Hardware Diagnostics'},
      {'val': '6.56 GPA', 'label': 'Software Dev (USQ)'},
      {'val': 'Top 1%', 'label': 'TAFE Grad of Year'},
    ];

    if (isMobile) {
      return Column(
        children: metrics
            .map(
              (m) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                width: double.infinity,
                child: _buildMetricCard(m['val']!, m['label']!, isStretched: false),
              ),
            )
            .toList(),
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: metrics
            .map(
              (m) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: _buildMetricCard(m['val']!, m['label']!, isStretched: true),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildMetricCard(String value, String label, {bool isStretched = false}) {
    return HoverCard(
      height: isStretched ? double.infinity : null,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.cyan,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechStackSection(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            badge: 'Technical Arsenal',
            title: 'Core Technologies & Systems',
            subtitle:
                'A versatile full-stack toolkit proven in high-stakes production environments across banking, health management, and multi-tenant platforms.',
          ),
          ...PortfolioData.skillGroups.map((group) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: _buildTechGroupCard(group, isStretched: false),
            );
          }),
        ],
      );
    }

    final groups = PortfolioData.skillGroups;
    final rows = <Widget>[];
    for (var i = 0; i < groups.length; i += 2) {
      final g1 = groups[i];
      final g2 = (i + 1 < groups.length) ? groups[i + 1] : null;

      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildTechGroupCard(g1, isStretched: true)),
                const SizedBox(width: 24),
                Expanded(
                  child: g2 != null
                      ? _buildTechGroupCard(g2, isStretched: true)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          badge: 'Technical Arsenal',
          title: 'Core Technologies & Systems',
          subtitle:
              'A versatile full-stack toolkit proven in high-stakes production environments across banking, health management, and multi-tenant platforms.',
        ),
        ...rows,
      ],
    );
  }

  Widget _buildTechGroupCard(TechSkillGroup group, {required bool isStretched}) {
    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: group.skills
          .map((skill) => TechChip(label: skill))
          .toList(),
    );

    return HoverCard(
      height: isStretched ? double.infinity : null,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColors.cyan,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  group.title,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (isStretched)
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: chips,
              ),
            )
          else
            chips,
        ],
      ),
    );
  }

  Widget _buildFeaturedWork(BuildContext context) {
    final featured = PortfolioData.projects.take(2).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Expanded(
              child: SectionHeader(
                badge: 'Selected Work',
                title: 'Featured Enterprise Projects',
                subtitle:
                    'Real-world platforms engineered with .NET, Angular, Azure, and Flutter.',
              ),
            ),
            if (!ResponsiveLayout.isMobile(context))
              Padding(
                padding: const EdgeInsets.only(bottom: 36),
                child: TextButton.icon(
                  onPressed: () => onNavigate(1),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: Text(
                    'View All 9 Projects',
                    style: GoogleFonts.spaceGrotesk(
                      fontWeight: FontWeight.bold,
                      color: AppColors.cyan,
                    ),
                  ),
                ),
              ),
          ],
        ),

        ...featured.map((project) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: HoverCard(
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.sky.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          project.client,
                          style: GoogleFonts.firaCode(
                            color: AppColors.sky,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.indigo.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          project.category,
                          style: GoogleFonts.firaCode(
                            color: AppColors.indigo,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    project.title,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    project.description,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.allTech
                        .map((tech) => TechChip(label: tech))
                        .toList(),
                  ),
                  if (project.externalUrl != null) ...[
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () => UrlHelper.openUrl(project.externalUrl!),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Visit Platform',
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.cyan,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.open_in_new_rounded, size: 14, color: AppColors.cyan),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),

        if (ResponsiveLayout.isMobile(context))
          Center(
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.cyan,
                side: const BorderSide(color: AppColors.cyan),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              onPressed: () => onNavigate(1),
              icon: const Icon(Icons.arrow_forward_rounded, size: 16),
              label: Text(
                'View All 9 Projects',
                style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCallToAction(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyan.withValues(alpha: 0.05),
            blurRadius: 40,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Let's Build Something Exceptional Together",
            textAlign: TextAlign.center,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              "Whether you're looking for a dependable full-stack engineer to lead development, architect Azure pipelines, or optimize high-load web systems, I'd love to connect.",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 28),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cyan,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => onNavigate(3),
            icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
            label: Text(
              'Start a Conversation',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
