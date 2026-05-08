import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const int _pageCount = 3;
  static const Color _primaryGreen = Color(0xFF66C475);
  static const Color _primaryText = Color(0xFF191919);
  static const Color _secondaryText = Color(0xFF6F6F6F);
  static const Color _inactiveDot = Color(0xFFD8D8D8);

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(firstTimeKey, false);
    await prefs.setBool(isGuestKey, false);

    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, signInRoute, (route) => false);
  }

  void _continue() {
    if (_currentPage == _pageCount - 1) {
      _finishOnboarding();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isShort = constraints.maxHeight < 720;

            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (page) {
                      setState(() => _currentPage = page);
                    },
                    children: const [
                      _FreshCoffeeOnboardingPage(),
                      _ChooseBeansOnboardingPage(),
                      _DeliveredWarmOnboardingPage(),
                    ],
                  ),
                ),
                _OnboardingFooter(
                  currentPage: _currentPage,
                  pageCount: _pageCount,
                  isShort: isShort,
                  primaryLabel: _primaryLabel,
                  onContinue: _continue,
                  onSkip: _finishOnboarding,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String get _primaryLabel {
    if (_currentPage == _pageCount - 1) {
      return 'GET STARTED';
    }
    if (_currentPage == 1) {
      return 'NEXT';
    }
    return 'CONTINUE';
  }
}

class _FreshCoffeeOnboardingPage extends StatelessWidget {
  const _FreshCoffeeOnboardingPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
              aspectRatio: 1.3,
              child: Image.asset(
                'assets/images/onboarding/fresh-coffee.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const ColoredBox(
                    color: Color(0xFFF3F3F3),
                    child: Center(
                      child: Icon(Icons.local_cafe, size: 64),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Fresh Coffee\nIn 10 Minutes',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _OnboardingPageState._primaryText,
              fontSize: 28,
              height: 1.12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 26),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Discover warm brews, seasonal beans, and \n'
              'pastries from nearby artisan coffee shops.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _OnboardingPageState._secondaryText,
                fontSize: 14,
                height: 1.55,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChooseBeansOnboardingPage extends StatelessWidget {
  const _ChooseBeansOnboardingPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
              aspectRatio: 1.3,
              child: Image.asset(
                'assets/images/onboarding/choose-beans.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const ColoredBox(
                    color: Color(0xFFF3F3F3),
                    child: Center(
                      child: Icon(Icons.coffee, size: 64),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Choose Beans\nYou Love',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _OnboardingPageState._primaryText,
              fontSize: 28,
              height: 1.12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 26),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Single-origin, blends, or decaf. Filter by roast\n'
              'level, flavor notes, and brewing style.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _OnboardingPageState._secondaryText,
                fontSize: 14,
                height: 1.55,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveredWarmOnboardingPage extends StatelessWidget {
  const _DeliveredWarmOnboardingPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
              aspectRatio: 1.3,
              child: Image.asset(
                'assets/images/onboarding/fresh-coffee.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const ColoredBox(
                    color: Color(0xFFF3F3F3),
                    child: Center(
                      child: Icon(Icons.local_cafe, size: 64),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Delivered Warm\nAt Your Door',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _OnboardingPageState._primaryText,
              fontSize: 28,
              height: 1.12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 26),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Track your order in real time, chat with\n'
              'baristas, and enjoy your daily ritual faster.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _OnboardingPageState._secondaryText,
                fontSize: 14,
                height: 1.55,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingFooter extends StatelessWidget {
  const _OnboardingFooter({
    required this.currentPage,
    required this.pageCount,
    required this.isShort,
    required this.primaryLabel,
    required this.onContinue,
    required this.onSkip,
  });

  final int currentPage;
  final int pageCount;
  final bool isShort;
  final String primaryLabel;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, isShort ? 8 : 24, 24, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              pageCount,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: index == currentPage ? 28 : 10,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: index == currentPage
                      ? _OnboardingPageState._primaryGreen
                      : _OnboardingPageState._inactiveDot,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
          SizedBox(height: isShort ? 16 : 20),
          SizedBox(
            width: double.infinity,
            height: isShort ? 42 : 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                elevation: 3,
                shadowColor:
                    _OnboardingPageState._primaryGreen.withValues(alpha: 0.4),
                backgroundColor: _OnboardingPageState._primaryGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: onContinue,
              child: Text(
                primaryLabel,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
          TextButton(
            onPressed: onSkip,
            child: const Text(
              'SKIP',
              style: TextStyle(
                color: _OnboardingPageState._secondaryText,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
