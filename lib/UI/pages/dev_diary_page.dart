import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/blog_data.dart';
import '../../services/analytics_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
import '../components/scroll_reveal.dart';
import '../components/section_header.dart';
import '../components/tech_chip.dart';

class DevDiaryPage extends StatefulWidget {
  final String title;

  const DevDiaryPage({super.key, required this.title});

  @override
  State<DevDiaryPage> createState() => _DevDiaryPageState();
}

class _DevDiaryPageState extends State<DevDiaryPage> {
  String _selectedCategory = 'All';
  final Set<String> _selectedTags = <String>{};

  Color _categoryColor(BuildContext context, String category) {
    final colors = context.colors;
    switch (category) {
      case 'Professional Identity':
        return colors.cyan;
      case 'Skills & Growth':
        return colors.emerald;
      case 'ICT & AI Trends':
        return colors.indigo;
      case 'Project Case Studies':
        return colors.sky;
      case 'Wellbeing & Career':
        return colors.amber;
      default:
        return colors.cyan;
    }
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        _selectedTags.add(tag);
      }
    });
  }

  void _resetFilters() {
    setState(() {
      _selectedCategory = 'All';
      _selectedTags.clear();
    });
  }

  Widget _buildCategoryFilterBar(BuildContext context) {
    final colors = context.colors;

    final chips = BlogData.categories.asMap().entries.map((entry) {
      final index = entry.key;
      final category = entry.value;
      final isSelected = _selectedCategory == category;
      final isLast = index == BlogData.categories.length - 1;

      return Padding(
        padding: EdgeInsets.only(
          right: isLast ? 0.0 : 10.0,
          bottom: 4.0,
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
    }).toList();

    return _HorizontalPillScrollBar(
      scrollTooltipPrefix: 'categories',
      children: chips,
    );
  }

  Widget _buildTagFilterBar(BuildContext context) {
    final colors = context.colors;
    final allSelected = _selectedTags.isEmpty;

    final chips = <Widget>[
      Padding(
        padding: const EdgeInsets.only(right: 8.0, bottom: 4.0),
        child: FilterChip(
          label: Text(
            'All Tags',
            style: GoogleFonts.firaCode(
              color: allSelected ? colors.onPrimary : colors.textSecondary,
              fontWeight: allSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 12,
            ),
          ),
          selected: allSelected,
          selectedColor: colors.sky,
          backgroundColor: colors.surface,
          showCheckmark: false,
          side: BorderSide(
            color: allSelected ? colors.sky : colors.border,
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          onSelected: (_) {
            if (_selectedTags.isNotEmpty) {
              setState(() => _selectedTags.clear());
            }
          },
        ),
      ),
      ...BlogData.allTags.asMap().entries.map((entry) {
        final index = entry.key;
        final tag = entry.value;
        final isSelected = _selectedTags.contains(tag);
        final isLast = index == BlogData.allTags.length - 1;

        return Padding(
          padding: EdgeInsets.only(
            right: isLast ? 0.0 : 8.0,
            bottom: 4.0,
          ),
          child: AnimatedScale(
            scale: isSelected ? 1.03 : 1.0,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            child: FilterChip(
              label: Text(
                '#$tag',
                style: GoogleFonts.firaCode(
                  color: isSelected ? colors.onPrimary : colors.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              selected: isSelected,
              selectedColor: colors.sky,
              checkmarkColor: colors.onPrimary,
              backgroundColor: colors.surface,
              showCheckmark: true,
              side: BorderSide(
                color: isSelected ? colors.sky : colors.border,
                width: 1,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              onSelected: (_) => _toggleTag(tag),
            ),
          ),
        );
      }),
    ];

    return _HorizontalPillScrollBar(
      scrollTooltipPrefix: 'tags',
      accentColor: colors.sky,
      children: chips,
    );
  }

  void _openArticle(BuildContext context, BlogPost post) {
    final isMobile = ResponsiveLayout.isMobile(context);

    AnalyticsService().logEvent(
      name: 'dev_diary_entry_opened',
      parameters: {
        'post_id': post.id,
        'category': post.category,
      },
    );

    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close Dev Diary entry',
      barrierColor: Colors.black.withValues(alpha: 0.72),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return _BlogReaderModal(
          post: post,
          isMobile: isMobile,
          accentColor: _categoryColor(dialogContext, post.category),
        );
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        if (isMobile) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.08),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(
              opacity: curved,
              child: child,
            ),
          );
        }

        return ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curved),
          child: FadeTransition(
            opacity: curved,
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final filteredPosts = BlogData.posts.where((post) {
      final matchesCategory =
          _selectedCategory == 'All' || post.category == _selectedCategory;
      final matchesTags = _selectedTags.isEmpty ||
          post.tags.any((tag) => _selectedTags.contains(tag));
      return matchesCategory && matchesTags;
    }).toList();

    final sortedTagsKey = (_selectedTags.toList()..sort()).join(',');
    final filterKey = '$_selectedCategory|$sortedTagsKey';
    final hasActiveFilter =
        _selectedCategory != 'All' || _selectedTags.isNotEmpty;

    return SingleChildScrollView(
      child: MaxWidthContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              badge: 'Reflective Journal',
              title: 'Dev Diary',
              subtitle:
                  'Stories, trade-offs, and honest lessons learnt building software across fintech, healthcare, cloud infrastructure, and life outside the terminal.',
            ),

            // Row 1: Category Filter Bar (Single Select)
            _buildCategoryFilterBar(context),

            const SizedBox(height: 10),

            // Row 2: Tag Filter Bar (Multi Select)
            _buildTagFilterBar(context),

            if (hasActiveFilter) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Showing ${filteredPosts.length} of ${BlogData.posts.length} articles',
                      style: GoogleFonts.firaCode(
                        fontSize: 12,
                        color: colors.textMuted,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: colors.cyan,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    onPressed: _resetFilters,
                    icon: const Icon(Icons.restart_alt_rounded, size: 15),
                    label: Text(
                      'Clear filters',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 28),

            // Blog Cards Grid with Filter Transition Animations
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
                key: ValueKey<String>(filterKey),
                child: filteredPosts.isEmpty
                    ? _buildEmptyState(context)
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final isMobile = ResponsiveLayout.isMobile(context);

                          if (isMobile) {
                            return Column(
                              children:
                                  filteredPosts.asMap().entries.map((entry) {
                                final index = entry.key;
                                final post = entry.value;
                                return ScrollReveal(
                                  key: ValueKey<String>(
                                    '$filterKey-${post.id}',
                                  ),
                                  delay:
                                      Duration(milliseconds: (index % 3) * 80),
                                  beginOffset: const Offset(0, 0.14),
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 24),
                                    child: _buildBlogCard(
                                      context,
                                      post,
                                      isStretched: false,
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          }

                          final rows = <Widget>[];
                          for (var i = 0; i < filteredPosts.length; i += 2) {
                            final p1 = filteredPosts[i];
                            final p2 = (i + 1 < filteredPosts.length)
                                ? filteredPosts[i + 1]
                                : null;

                            rows.add(
                              Padding(
                                padding: const EdgeInsets.only(bottom: 24),
                                child: IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        child: ScrollReveal(
                                          key: ValueKey<String>(
                                            '$filterKey-${p1.id}',
                                          ),
                                          beginOffset:
                                              const Offset(-0.14, 0.14),
                                          child: _buildBlogCard(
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
                                                  '$filterKey-${p2.id}',
                                                ),
                                                delay: const Duration(
                                                  milliseconds: 120,
                                                ),
                                                beginOffset:
                                                    const Offset(0.14, 0.14),
                                                child: _buildBlogCard(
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

            const SizedBox(height: 16),

            // Footer Disclosure near bottom
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.auto_awesome_outlined,
                    size: 18,
                    color: colors.textMuted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      BlogData.aiImageDisclosure,
                      style: GoogleFonts.inter(
                        fontSize: 12.5,
                        color: colors.textMuted,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        children: [
          Icon(
            Icons.filter_alt_off_outlined,
            size: 36,
            color: colors.textMuted,
          ),
          const SizedBox(height: 14),
          Text(
            'No articles match that category and tag combination',
            textAlign: TextAlign.center,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try selecting another category or clearing your active tags.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.cyan,
              side: BorderSide(color: colors.cyan),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: _resetFilters,
            icon: const Icon(Icons.restart_alt_rounded, size: 16),
            label: Text(
              'Reset Filters',
              style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlogCard(
    BuildContext context,
    BlogPost post, {
    bool isStretched = false,
  }) {
    final colors = context.colors;
    final accent = _categoryColor(context, post.category);

    return HoverCard(
      borderColor: accent,
      padding: const EdgeInsets.all(22),
      onTap: () => _openArticle(context, post),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isStretched
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.start,
        mainAxisSize: isStretched ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Topic Thumbnail Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 152,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: Border.all(color: colors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    post.imageAsset,
                    fit: BoxFit.cover,
                    semanticLabel: post.imageAlt,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.article_outlined,
                          size: 36,
                          color: accent.withValues(alpha: 0.6),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Category & Meta Row
              Wrap(
                spacing: 10,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      post.category,
                      style: GoogleFonts.firaCode(
                        color: accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '${post.publishedDate} • ${post.readTime}',
                    style: GoogleFonts.firaCode(
                      color: colors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Subject Title
              Text(
                post.title,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colors.textPrimary,
                  height: 1.28,
                ),
              ),

              const SizedBox(height: 10),

              // Short Description / Blurb
              Text(
                post.blurb,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: colors.textSecondary,
                  height: 1.55,
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),
              Divider(color: colors.border, height: 1),
              const SizedBox(height: 14),

              // Tags
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: post.tags
                    .map((tag) => TechChip(label: '#$tag', color: accent))
                    .toList(),
              ),

              const SizedBox(height: 16),

              // Read Action Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Read Article',
                    style: GoogleFonts.spaceGrotesk(
                      color: colors.cyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 15,
                    color: colors.cyan,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HorizontalPillScrollBar extends StatefulWidget {
  final List<Widget> children;
  final String scrollTooltipPrefix;
  final Color? accentColor;

  const _HorizontalPillScrollBar({
    required this.children,
    required this.scrollTooltipPrefix,
    this.accentColor,
  });

  @override
  State<_HorizontalPillScrollBar> createState() =>
      _HorizontalPillScrollBarState();
}

class _HorizontalPillScrollBarState extends State<_HorizontalPillScrollBar> {
  final ScrollController _controller = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateArrows);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateArrows());
  }

  @override
  void dispose() {
    _controller.removeListener(_updateArrows);
    _controller.dispose();
    super.dispose();
  }

  void _updateArrows() {
    if (!mounted || !_controller.hasClients) return;
    final pos = _controller.position;
    final canLeft = pos.pixels > 2.0;
    final canRight =
        pos.maxScrollExtent > 2.0 && pos.pixels < pos.maxScrollExtent - 2.0;

    if (canLeft != _canScrollLeft || canRight != _canScrollRight) {
      setState(() {
        _canScrollLeft = canLeft;
        _canScrollRight = canRight;
      });
    }
  }

  void _scrollBy(double delta) {
    if (!_controller.hasClients) return;
    final pos = _controller.position;
    final target = (pos.pixels + delta).clamp(0.0, pos.maxScrollExtent);
    _controller.animateTo(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildArrowButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    required bool isLeft,
  }) {
    final colors = context.colors;
    final accent = widget.accentColor ?? colors.cyan;

    return Padding(
      padding: EdgeInsets.only(
        right: isLeft ? 8.0 : 0.0,
        left: isLeft ? 0.0 : 8.0,
        bottom: 4.0,
      ),
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: colors.surface,
          shape: CircleBorder(
            side: BorderSide(
              color: accent.withValues(alpha: 0.45),
              width: 1.2,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashColor: accent.withValues(alpha: 0.15),
            child: SizedBox(
              width: 32,
              height: 32,
              child: Icon(
                icon,
                size: 19,
                color: accent,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final row = Row(children: widget.children);

    if (!isMobile) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: row,
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: _canScrollLeft
              ? _buildArrowButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Scroll ${widget.scrollTooltipPrefix} left',
                  onTap: () => _scrollBy(-160),
                  isLeft: true,
                )
              : const SizedBox.shrink(),
        ),
        Expanded(
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: (_) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _updateArrows();
              });
              return false;
            },
            child: SingleChildScrollView(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              child: row,
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: _canScrollRight
              ? _buildArrowButton(
                  icon: Icons.chevron_right_rounded,
                  tooltip: 'Scroll ${widget.scrollTooltipPrefix} right',
                  onTap: () => _scrollBy(160),
                  isLeft: false,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _BlogReaderModal extends StatelessWidget {
  final BlogPost post;
  final bool isMobile;
  final Color accentColor;

  const _BlogReaderModal({
    required this.post,
    required this.isMobile,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final screenSize = MediaQuery.sizeOf(context);

    final content = Column(
      mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
      children: [
        // Sticky Header with Top-Right Close Button
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 24,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border(
              bottom: BorderSide(color: colors.border),
            ),
            borderRadius: isMobile
                ? BorderRadius.zero
                : const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  post.category,
                  style: GoogleFonts.firaCode(
                    color: accentColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${post.publishedDate} • ${post.readTime}',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.firaCode(
                    color: colors.textMuted,
                    fontSize: 12,
                  ),
                ),
              ),
              Tooltip(
                message: 'Close article',
                child: Material(
                  color: colors.card,
                  shape: CircleBorder(
                    side: BorderSide(color: colors.borderLight),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    customBorder: const CircleBorder(),
                    child: SizedBox(
                      width: 36,
                      height: 36,
                      child: Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Scrollable Article Body
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 20 : 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Featured Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    height: isMobile ? 185 : 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      border: Border.all(color: colors.border),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Image.asset(
                      post.imageAsset,
                      fit: BoxFit.cover,
                      semanticLabel: post.imageAlt,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            Icons.article_outlined,
                            size: 44,
                            color: accentColor.withValues(alpha: 0.6),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Subject Title
                Text(
                  post.title,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: isMobile ? 24 : 30,
                    fontWeight: FontWeight.bold,
                    color: colors.textPrimary,
                    height: 1.24,
                  ),
                ),

                const SizedBox(height: 14),

                // Tags
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: post.tags
                      .map((tag) => TechChip(label: '#$tag', color: accentColor))
                      .toList(),
                ),

                const SizedBox(height: 24),
                Divider(color: colors.border),
                const SizedBox(height: 24),

                // Article Sections & Paragraphs
                ...post.sections.map(
                  (section) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (section.heading != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          section.heading!,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: isMobile ? 19 : 21,
                            fontWeight: FontWeight.bold,
                            color: colors.textPrimary,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      ...section.paragraphs.map(
                        (paragraph) => Padding(
                          padding: const EdgeInsets.only(bottom: 18),
                          child: Text(
                            paragraph,
                            style: GoogleFonts.inter(
                              fontSize: 15.5,
                              color: colors.textPrimary.withValues(alpha: 0.92),
                              height: 1.75,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Visual Breakdown / Infographic Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.insights_rounded,
                            size: 18,
                            color: accentColor,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              post.infographicTitle,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ...post.infographicItems.asMap().entries.map((entry) {
                        final idx = entry.key;
                        final item = entry.value;
                        final isLast = idx == post.infographicItems.length - 1;
                        return Padding(
                          padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colors.card,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: colors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.label,
                                  style: GoogleFonts.firaCode(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: accentColor,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.detail,
                                  style: GoogleFonts.inter(
                                    fontSize: 13.5,
                                    color: colors.textSecondary,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                // Subtle Links to Mentioned Live Systems / Repos
                if (post.relatedLinks.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: post.relatedLinks.map((link) {
                      return OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.cyan,
                          side: BorderSide(
                            color: colors.cyan.withValues(alpha: 0.45),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => UrlHelper.openUrl(link.url),
                        icon: const FaIcon(
                          FontAwesomeIcons.arrowUpRightFromSquare,
                          size: 12,
                        ),
                        label: Text(
                          link.label,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],

                const SizedBox(height: 24),
                Divider(color: colors.border),
                const SizedBox(height: 16),

                // References & AI Illustration Note
                if (post.references.isNotEmpty) ...[
                  Text(
                    'References & Further Reading',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...post.references.map(
                    (ref) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        ref,
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          color: colors.textSecondary,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: colors.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.auto_awesome_outlined,
                        size: 16,
                        color: colors.textMuted,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          BlogData.aiImageDisclosure,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: colors.textMuted,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Bottom Close Button for Convenience
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.textPrimary,
                      side: BorderSide(color: colors.borderLight),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: Text(
                      'Back to Dev Diary',
                      style: GoogleFonts.spaceGrotesk(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    if (isMobile) {
      return Material(
        color: colors.background,
        child: SafeArea(
          child: SizedBox.expand(child: content),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 840,
          maxHeight: screenSize.height * 0.9,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Material(
            color: colors.background,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: colors.borderLight, width: 1.2),
            ),
            clipBehavior: Clip.antiAlias,
            elevation: 24,
            child: content,
          ),
        ),
      ),
    );
  }
}
