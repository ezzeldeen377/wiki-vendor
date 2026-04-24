import 'package:flutter/material.dart';

class AnimatedAuthScreenWrapper extends StatefulWidget {
  final Widget child;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const AnimatedAuthScreenWrapper({
    super.key,
    required this.child,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  State<AnimatedAuthScreenWrapper> createState() =>
      _AnimatedAuthScreenWrapperState();
}

class _AnimatedAuthScreenWrapperState extends State<AnimatedAuthScreenWrapper>
    with TickerProviderStateMixin {
  late AnimationController _topCircleController;
  late AnimationController _bottomCircleController;
  late AnimationController _contentController;

  late Animation<double> _topCircleAnimation;
  late Animation<double> _bottomCircleAnimation;
  late Animation<double> _contentAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _topCircleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _bottomCircleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Create curved animations
    _topCircleAnimation = CurvedAnimation(
      parent: _topCircleController,
      curve: Curves.elasticOut,
    );

    _bottomCircleAnimation = CurvedAnimation(
      parent: _bottomCircleController,
      curve: Curves.elasticOut,
    );

    _contentAnimation = CurvedAnimation(
      parent: _contentController,
      curve: Curves.easeOutCubic,
    );

    // Start animations with stagger
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _topCircleController.forward();
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _bottomCircleController.forward();
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _contentController.forward();
    });
  }

  @override
  void dispose() {
    _topCircleController.dispose();
    _bottomCircleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Top-right decorative circle
            Positioned(
              top: -100,
              right: -100,
              child: ScaleTransition(
                scale: _topCircleAnimation,
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        primaryColor.withValues(alpha: 0.3),
                        primaryColor.withValues(alpha: 0.1),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),

            // Bottom-left decorative circle
            Positioned(
              bottom: -80,
              left: -80,
              child: ScaleTransition(
                scale: _bottomCircleAnimation,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        primaryColor.withValues(alpha: 0.2),
                        primaryColor.withValues(alpha: 0.05),
                      ],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                  ),
                ),
              ),
            ),

            // Main content with fade and slide animation
            FadeTransition(
              opacity: _contentAnimation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(_contentAnimation),
                child: widget.child,
              ),
            ),

            // Back button with fade animation
            if (widget.showBackButton)
              Positioned(
                top: 16,
                left: 16,
                child: FadeTransition(
                  opacity: _contentAnimation,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_rounded),
                    onPressed:
                        widget.onBackPressed ?? () => Navigator.pop(context),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
