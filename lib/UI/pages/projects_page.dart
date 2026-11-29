import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
import '../components/scroll_reveal.dart';
import '../components/section_header.dart';
import '../components/tech_chip.dart';

class ProjectsPage extends StatefulWidget {
  final String title;

  const ProjectsPage({super.key, required this.title});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  String _selectedCategory = 'All';
  final ScrollController _filterScrollController = ScrollController();
  bool _canScrollFilterLeft = false;
  bool _canScrollFilterRight = false;

  final List<String> _categories = const [
    'All',
    'Full Stack',
    'Mobile & Flutter',
    'Back End & APIs',
    'Front End',
    'Security & Auth',
    'Cloud & DevOps',
  ];

  @override
  void initState() {
    super.initState();
    _filterScrollController.addListener(_updateFilterScrollArrows);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateFilterScrollArrows();
    });
  }

  @override
  void dispose() {
    _filterScrollController.removeListener(_updateFilterScrollArrows);
    _filterScrollController.dispose();
    super.dispose();
  }

  void _updateFilterScrollArrows() {
    if (!mounted || !_filterScrollController.hasClients) return;
    final position = _filterScrollController.position;
    final canLeft = position.pixels > 2.0;
    final canRight = position.maxScrollExtent > 2.0 &&
        position.pixels < position.maxScrollExtent - 2.0;

    if (canLeft != _canScrollFilterLeft || canRight != _canScrollFilterRight) {
      setState(() {
        _canScrollFilterLeft = canLeft;
        _canScrollFilterRight = canRight;
      });
    }
  }

  void _scrollFilterBy(double delta) {
    if (!_filterScrollController.hasClients) return;
    final pos = _filterScrollController.position;
    final target = (pos.pixels + delta).clamp(0.0, pos.maxScrollExtent);
    _filterScrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildFilterArrowButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    required bool isLeft,
  }) {
    final colors = context.colors;

    return Padding(
      padding: EdgeInsets.only(
        right: isLeft ? 8.0 : 0.0,
        left: isLeft ? 0.0 : 8.0,
        bottom: 8.0,
      ),
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: colors.surface,
          shape: CircleBorder(
            side: BorderSide(
              color: colors.cyan.withValues(alpha: 0.45),
              width: 1.2,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashColor: colors.cyan.withValues(alpha: 0.15),
            child: SizedBox(
              width: 34,
              height: 34,
              child: Icon(
                icon,
                size: 20,
                color: colors.cyan,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryFilterBar(BuildContext context) {
    final colors = context.colors;
    final isMobile = ResponsiveLayout.isMobile(context);

    final chipsRow = Row(
      children: _categories.asMap().entries.map((entry) {
        final index = entry.key;
        final category = entry.value;
        final isSelected = _selectedCategory == category;
        final isLast = index == _categories.length - 1;

        return Padding(
          padding: EdgeInsets.only(
            right: isLast ? 0.0 : 10.0,
            bottom: 8.0,
          ),
          child: AnimatedScale(
            scale: isSelected ? 1.04 : 1.0,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            child: ChoiceChip(
              label: Text(
                category,
                style: GoogleFonts.spaceGrotesk(
                  color: isSelected ? colors.onPrimary : colors.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
              selected: isSelected,
              selectedColor: colors.cyan,
              backgroundColor: colors.surface,
              showCheckmark: false,
              side: BorderSide(
                color: isSelected ? colors.cyan : colors.border,
                width: 1,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              onSelected: (selected) {
                if (selected) {
                  setState(() => _selectedCategory = category);
                }
              },
            ),
          ),
        );
      }).toList(),
    );

    if (!isMobile) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: chipsRow,
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: _canScrollFilterLeft
              ? _buildFilterArrowButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Scroll categories left',
                  onTap: () => _scrollFilterBy(-160),
                  isLeft: true,
                )
              : const SizedBox.shrink(),
        ),
        Expanded(
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (_) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _updateFilterScrollArrows();
              });
              return false;
            },
            child: SingleChildScrollView(
              controller: _filterScrollController,
              scrollDirection: Axis.horizontal,
              child: chipsRow,
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: _canScrollFilterRight
              ? _buildFilterArrowButton(
                  icon: Icons.chevron_right_rounded,
                  tooltip: 'Scroll categories right',
                  onTap: () => _scrollFilterBy(160),
                  isLeft: false,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProjects = _selectedCategory == 'All'
        ? PortfolioData.projects
        : PortfolioData.projects
            .where((p) => p.category == _selectedCategory)
            .toList();

    return SingleChildScrollView(
      child: MaxWidthContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              badge: 'Engineering Showcase',
              title: 'Projects & Production Systems',
              subtitle:
                  'A comprehensive breakdown of enterprise web platforms, fintech architectures, cloud migrations, and mobile applications I have delivered.',
            ),

            // Category Filter Bar
            _buildCategoryFilterBar(context),

            const SizedBox(height: 32),

            // Projects Grid with Filter Transition Animations
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 340),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (currentChild, previousChildren) {
                return Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    ...previousChildren,
                    ?currentChild,
                  ],
                );
              },
              transitionBuilder: (child, animation) {
                final slide = Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(animation);

                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: slide,
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey<String>(_selectedCategory),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = ResponsiveLayout.isMobile(context);

                    if (isMobile) {
                      return Column(
                        children: filteredProjects.asMap().entries.map((entry) {
                          final index = entry.key;
                          final project = entry.value;
                          return ScrollReveal(
                            key: ValueKey<String>(
                              '$_selectedCategory-${project.title}',
                            ),
                            delay: Duration(milliseconds: (index % 3) * 80),
                            beginOffset: const Offset(0, 0.14),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: _buildProjectCard(
                                context,
                                project,
                                isStretched: false,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }

                    final rows = <Widget>[];
                    for (var i = 0; i < filteredProjects.length; i += 2) {
                      final p1 = filteredProjects[i];
                      final p2 = (i + 1 < filteredProjects.length)
                          ? filteredProjects[i + 1]
                          : null;

                      rows.add(
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: ScrollReveal(
                                    key: ValueKey<String>(
                                      '$_selectedCategory-${p1.title}',
                                    ),
                                    beginOffset: const Offset(-0.14, 0.14),
                                    child: _buildProjectCard(
                                      context,
                                      p1,
                                      isStretched: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 24),
                                Expanded(
                                  child: p2 != null
                                      ? ScrollReveal(
                                          key: ValueKey<String>(
                                            '$_selectedCategory-${p2.title}',
                                          ),
                                          delay: const Duration(milliseconds: 120),
                                          beginOffset: const Offset(0.14, 0.14),
                                          child: _buildProjectCard(
                                            context,
                                            p2,
                                            isStretched: true,
                                          ),
                                        )
                                      : const SizedBox(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    return Column(children: rows);
                  },
                ),
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context,
    ProjectItem project, {
    bool isStretched = false,
  }) {
    final colors = context.colors;

    return HoverCard(
      height: isStretched ? double.infinity : null,
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Tags
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.cyan.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.client,
                  style: GoogleFonts.firaCode(
                    color: colors.cyan,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.sky.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.category,
                  style: GoogleFonts.firaCode(
                    color: colors.sky,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Project Title
          Text(
            project.title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          // Description
          Text(
            project.description,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: colors.textSecondary,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),

          // Key Milestones / Highlights
          Text(
            'KEY MILESTONES & IMPACT:',
            style: GoogleFonts.firaCode(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: colors.textMuted,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          ...project.milestones.map((milestone) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 4, right: 8),
                    child: Icon(
                      Icons.check_circle_outline_rounded,
                      size: 14,
                      color: colors.emerald,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      milestone,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: colors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          if (isStretched) const Spacer(),
          const SizedBox(height: 18),
          Divider(color: colors.border, height: 1),
          const SizedBox(height: 16),

          // Tech Stack Chips
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: project.allTech
                .map((tech) => TechChip(label: tech))
                .toList(),
          ),

          // Action Link if available
          if (project.externalUrl != null) ...[
            const SizedBox(height: 20),
            InkWell(
              onTap: () => UrlHelper.openUrl(project.externalUrl!),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Visit Live Platform',
                    style: GoogleFonts.spaceGrotesk(
                      color: colors.cyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.open_in_new_rounded,
                    size: 14,
                    color: colors.cyan,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
