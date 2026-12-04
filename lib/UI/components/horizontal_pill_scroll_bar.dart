import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// A horizontal scrollable row of filter pills that automatically displays
/// fixed left/right chevron buttons whenever its children overflow the
/// available width on any viewport (mobile, tablet/iPad, or desktop).
///
/// Supports touch, trackpad, and mouse-drag scrolling in addition to arrow taps.
class HorizontalPillScrollBar extends StatefulWidget {
  final List<Widget> children;
  final String scrollTooltipPrefix;
  final Color? accentColor;
  final double bottomPadding;

  const HorizontalPillScrollBar({
    super.key,
    required this.children,
    required this.scrollTooltipPrefix,
    this.accentColor,
    this.bottomPadding = 4.0,
  });

  @override
  State<HorizontalPillScrollBar> createState() =>
      _HorizontalPillScrollBarState();
}

class _HorizontalPillScrollBarState extends State<HorizontalPillScrollBar> {
  final ScrollController _controller = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = false;
  double? _lastWidth;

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
        bottom: widget.bottomPadding,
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
              width: 34,
              height: 34,
              child: Icon(
                icon,
                size: 20,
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
    final scrollBehavior = ScrollConfiguration.of(context).copyWith(
      dragDevices: const {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      },
      scrollbars: false,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (_lastWidth != constraints.maxWidth) {
          _lastWidth = constraints.maxWidth;
          WidgetsBinding.instance.addPostFrameCallback((_) => _updateArrows());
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
                      onTap: () => _scrollBy(-200),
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
                child: ScrollConfiguration(
                  behavior: scrollBehavior,
                  child: SingleChildScrollView(
                    controller: _controller,
                    scrollDirection: Axis.horizontal,
                    child: Row(children: widget.children),
                  ),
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
                      onTap: () => _scrollBy(200),
                      isLeft: false,
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}
