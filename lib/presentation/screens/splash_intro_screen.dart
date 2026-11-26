import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// 3-page illustrated intro / splash shown on first launch.
class SplashIntroScreen extends StatefulWidget {
  const SplashIntroScreen({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<SplashIntroScreen> createState() => _SplashIntroScreenState();
}

class _SplashIntroScreenState extends State<SplashIntroScreen> {
  final _ctrl = PageController();
  int _page = 0;

  // Slide 1: Stressed brain → "Your brain can change"
  // Slide 2: Thumbs up / community → "You are not alone"
  // Slide 3: Woman breaking chains → "Peace is within reach"
  static const _slides = [
    _Slide(
      image: 'assets/splash/splash1.png',
      title: 'Your Brain Can Change',
      subtitle:
          'That overwhelmed feeling is not permanent.\n'
          'Every time you choose differently, your brain\n'
          'literally rewires itself. Science proves it.',
      bg: Color(0xFFE8EAF0), // light blue-grey matching image bg
    ),
    _Slide(
      image: 'assets/splash/splash2.png',
      title: 'You Are Not Alone',
      subtitle:
          'Thousands of people are on this\n'
          'recovery journey right now. Together we rise,\n'
          'together we win. You have got this.',
      bg: Color(0xFFFBEDE3), // warm peach matching image bg
    ),
    _Slide(
      image: 'assets/splash/splash3.png',
      title: 'Freedom Is Within Reach',
      subtitle:
          'Break free from what holds you back.\n'
          'A calmer, clearer, stronger you is waiting.\n'
          'One day at a time.',
      bg: Color(0xFFF2F0F0), // light grey matching image bg
    ),
  ];

  void _next() {
    if (_page < _slides.length - 1) {
      _ctrl.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onDone();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ── Page view ───────────────────────────────────────────────
          PageView.builder(
            controller: _ctrl,
            itemCount: _slides.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) => _SlidePage(slide: _slides[i]),
          ),

          // ── Skip button (top-right) ─────────────────────────────────
          if (_page < _slides.length - 1)
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              right: 20,
              child: TextButton(
                onPressed: widget.onDone,
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

          // ── Bottom controls ─────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              children: [
                // Dot indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _slides.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _page == i ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _page == i
                            ? AppColors.accent
                            : AppColors.accent.withAlpha(60),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Next / Get Started button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 4,
                        shadowColor: AppColors.accent.withAlpha(80),
                      ),
                      child: Text(
                        _page == _slides.length - 1
                            ? 'Get Started'
                            : 'Next →',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Individual slide page ────────────────────────────────────────────────────

class _SlidePage extends StatelessWidget {
  const _SlidePage({required this.slide});
  final _Slide slide;

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.of(context).size.height;
    final topPad = MediaQuery.of(context).padding.top;

    return Container(
      color: slide.bg,
      child: Column(
        children: [
          SizedBox(height: topPad + 48),

          // ── Illustration: fills most of the screen ──────────────────
          SizedBox(
            height: screenH * 0.45,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  slide.image,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Center(
                      child: Icon(Icons.psychology_rounded, size: 80, color: AppColors.accent),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 36),

          // ── Title ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Text(
              slide.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade900,
                fontSize: 28,
                fontWeight: FontWeight.w900,
                height: 1.2,
                letterSpacing: -0.5,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ── Subtitle ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              slide.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

// ── Data class ───────────────────────────────────────────────────────────────

class _Slide {
  const _Slide({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.bg,
  });
  final String image;
  final String title;
  final String subtitle;
  final Color bg;
}
