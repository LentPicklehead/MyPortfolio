import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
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
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _categories.map((category) {
                  final isSelected = _selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12.0, bottom: 8.0),
                    child: ChoiceChip(
                      label: Text(
                        category,
                        style: GoogleFonts.spaceGrotesk(
                          color: isSelected ? Colors.black : AppColors.textSecondary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: AppColors.cyan,
                      backgroundColor: AppColors.surface,
                      showCheckmark: false,
                      side: BorderSide(
                        color: isSelected ? AppColors.cyan : AppColors.border,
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
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 32),

            // Projects Grid
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = ResponsiveLayout.isMobile(context);

                if (isMobile) {
                  return Column(
                    children: filteredProjects.map((project) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: _buildProjectCard(project, isStretched: false),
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
                              child: _buildProjectCard(p1, isStretched: true),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: p2 != null
                                  ? _buildProjectCard(p2, isStretched: true)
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

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(ProjectItem project, {bool isStretched = false}) {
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
                  color: AppColors.cyan.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.client,
                  style: GoogleFonts.firaCode(
                    color: AppColors.cyan,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.sky.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.category,
                  style: GoogleFonts.firaCode(
                    color: AppColors.sky,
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
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          // Description
          Text(
            project.description,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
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
              color: AppColors.textMuted,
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
                  const Padding(
                    padding: EdgeInsets.only(top: 4, right: 8),
                    child: Icon(
                      Icons.check_circle_outline_rounded,
                      size: 14,
                      color: AppColors.emerald,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      milestone,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: AppColors.textSecondary,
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
          const Divider(color: AppColors.border, height: 1),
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
                      color: AppColors.cyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.open_in_new_rounded,
                    size: 14,
                    color: AppColors.cyan,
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