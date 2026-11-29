import 'dart:async';
import 'package:flutter/material.dart';

/// Reveals [child] with a noticeable slide-in and fade-in animation whenever
/// it enters the visible viewport, and resets silently once scrolled completely
/// off-screen so the animation replays each time the user scrolls past it.
///
/// Compatible with `IntrinsicHeight` rows because `FadeTransition` and
/// `SlideTransition` do not alter layout measurements.
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final Offset beginOffset;
  final Curve curve;

  const ScrollReveal({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.delay = Duration.zero,
    this.beginOffset = const Offset(0, 0.24),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  ScrollPosition? _scrollPosition;
  Timer? _delayTimer;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    final curved = CurvedAnimation(parent: _controller, curve: widget.curve);
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slide = Tween<Offset>(
      begin: widget.beginOffset,
      end: Offset.zero,
    ).animate(curved);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkVisibility();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newPosition = Scrollable.maybeOf(context)?.position;
    if (_scrollPosition != newPosition) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = newPosition;
      _scrollPosition?.addListener(_checkVisibility);
    }
  }

  void _checkVisibility() {
    if (!mounted) return;

    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final topLeft = renderObject.localToGlobal(Offset.zero);
    final top = topLeft.dy;
    final bottom = top + renderObject.size.height;
    final viewportHeight = MediaQuery.sizeOf(context).height;

    if (_scrollPosition == null) {
      if (!_isVisible) _triggerIn();
      return;
    }

    // Trigger only when the card has scrolled comfortably into view (20% up
    // from the bottom edge) so both left and right cards animate clearly in
    // front of the user. Also trigger if the user has reached the bottom of
    // the scroll view so trailing cards never get stuck hidden.
    final isAtBottom = _scrollPosition!.maxScrollExtent > 0 &&
        _scrollPosition!.pixels >= _scrollPosition!.maxScrollExtent - 24;
    final isInActiveBand =
        (top <= viewportHeight * 0.80 ||
            (isAtBottom && top < viewportHeight)) &&
        bottom >= viewportHeight * 0.12;

    // Reset silently once the card has scrolled completely off-screen
    // (either above the top or below the bottom) so it replays next time.
    final isCompletelyOffScreen =
        top > viewportHeight * 1.02 || bottom < -10.0;

    if (!_isVisible && isInActiveBand) {
      _triggerIn();
    } else if (_isVisible && isCompletelyOffScreen) {
      _resetOffScreen();
    }
  }

  void _triggerIn() {
    _isVisible = true;
    _delayTimer?.cancel();

    if (widget.delay == Duration.zero) {
      if (mounted) _controller.forward(from: 0.0);
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted && _isVisible) {
          _controller.forward(from: 0.0);
        }
      });
    }
  }

  void _resetOffScreen() {
    _isVisible = false;
    _delayTimer?.cancel();
    if (mounted) {
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _scrollPosition?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}
