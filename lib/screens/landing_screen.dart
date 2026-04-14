import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _bgAnimationController;
  late Animation<double> _bgAnimation;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      icon: Icons.receipt_long_rounded,
      title: 'Track Every Bill',
      subtitle:
          'Keep all your recurring expenses organized\nin one beautiful, intuitive dashboard.',
      accentColor: Color(0xFF6750A4),
      gradientColors: [Color(0xFF1A1030), Color(0xFF2D1B69)],
    ),
    _OnboardingPage(
      icon: Icons.notifications_active_rounded,
      title: 'Never Miss a Due Date',
      subtitle:
          'Smart reminders alert you 24 hours before\neach payment — set it and forget it.',
      accentColor: Color(0xFF00BFA5),
      gradientColors: [Color(0xFF0D2B2A), Color(0xFF0A3D50)],
    ),
    _OnboardingPage(
      icon: Icons.analytics_rounded,
      title: 'Visualize Your Spending',
      subtitle:
          'Beautiful charts break down where your\nmoney goes — category by category.',
      accentColor: Color(0xFFFF6B6B),
      gradientColors: [Color(0xFF2B1215), Color(0xFF3D1A2A)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: true);
    _bgAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bgAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _bgAnimationController.dispose();
    super.dispose();
  }

  Future<void> _onGetStarted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenLanding', true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgAnimationController,
        builder: (context, child) {
          return Stack(
            children: [
              // Animated gradient background
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _pages[_currentPage].gradientColors,
                  ),
                ),
              ),

              // Floating orbs for depth
              ..._buildFloatingOrbs(size),

              // Main content
              SafeArea(
                child: Column(
                  children: [
                    // Skip button
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: TextButton(
                          onPressed: _onGetStarted,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white70,
                          ),
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 16,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ).animate().fade(delay: 800.ms, duration: 500.ms),

                    // PageView
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _pages.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                        },
                        itemBuilder: (context, index) {
                          return _buildPage(_pages[index], size);
                        },
                      ),
                    ),

                    // Bottom controls
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
                      child: Column(
                        children: [
                          // Page indicators
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              _pages.length,
                              (index) => _buildDot(index),
                            ),
                          ),
                          const SizedBox(height: 40),

                          // CTA Button
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: SizedBox(
                              key: ValueKey(isLastPage),
                              width: double.infinity,
                              height: 58,
                              child: ElevatedButton(
                                onPressed: isLastPage
                                    ? _onGetStarted
                                    : () {
                                        _pageController.nextPage(
                                          duration:
                                              const Duration(milliseconds: 400),
                                          curve: Curves.easeOutCubic,
                                        );
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      _pages[_currentPage].accentColor,
                                  foregroundColor: Colors.white,
                                  elevation: 8,
                                  shadowColor: _pages[_currentPage]
                                      .accentColor
                                      .withOpacity(0.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      isLastPage
                                          ? 'Get Started'
                                          : 'Next',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    if (isLastPage) ...[
                                      const SizedBox(width: 8),
                                      const Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 22),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .fade(delay: 600.ms, duration: 500.ms)
                              .slideY(
                                  begin: 0.3,
                                  duration: 500.ms,
                                  curve: Curves.easeOut),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPage(_OnboardingPage page, Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with glassmorphism container
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  page.accentColor.withOpacity(0.3),
                  page.accentColor.withOpacity(0.05),
                ],
              ),
              border: Border.all(
                color: page.accentColor.withOpacity(0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: page.accentColor.withOpacity(0.2),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Icon(
              page.icon,
              size: 70,
              color: Colors.white,
            ),
          )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scaleXY(
                  begin: 1.0,
                  end: 1.05,
                  duration: 2000.ms,
                  curve: Curves.easeInOut),

          const SizedBox(height: 60),

          // Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
              height: 1.2,
            ),
          )
              .animate()
              .fade(delay: 200.ms, duration: 500.ms)
              .slideY(begin: 0.2, duration: 500.ms, curve: Curves.easeOut),

          const SizedBox(height: 20),

          // Subtitle
          Text(
            page.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 16,
              height: 1.6,
              letterSpacing: 0.2,
            ),
          )
              .animate()
              .fade(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.2, duration: 500.ms, curve: Curves.easeOut),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    final isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      height: 10,
      width: isActive ? 32 : 10,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: isActive
            ? _pages[_currentPage].accentColor
            : Colors.white.withOpacity(0.3),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: _pages[_currentPage].accentColor.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : [],
      ),
    );
  }

  List<Widget> _buildFloatingOrbs(Size size) {
    return [
      // Top-right orb
      Positioned(
        top: -80 + (_bgAnimation.value * 30),
        right: -60 + (_bgAnimation.value * 20),
        child: Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                _pages[_currentPage].accentColor.withOpacity(0.15),
                _pages[_currentPage].accentColor.withOpacity(0.0),
              ],
            ),
          ),
        ),
      ),
      // Bottom-left orb
      Positioned(
        bottom: -100 + (_bgAnimation.value * 40),
        left: -80 + (_bgAnimation.value * 25),
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                _pages[_currentPage].accentColor.withOpacity(0.1),
                _pages[_currentPage].accentColor.withOpacity(0.0),
              ],
            ),
          ),
        ),
      ),
      // Center floating orb
      Positioned(
        top: size.height * 0.3 + (_bgAnimation.value * 20),
        left: size.width * 0.6 - (_bgAnimation.value * 15),
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                _pages[_currentPage].accentColor.withOpacity(0.08),
                _pages[_currentPage].accentColor.withOpacity(0.0),
              ],
            ),
          ),
        ),
      ),
    ];
  }
}

class _OnboardingPage {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final List<Color> gradientColors;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.gradientColors,
  });
}


