import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/settings_provider.dart';
import 'main_navigation.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final TextEditingController _nameController = TextEditingController();

  final List<Map<String, dynamic>> _pages = [
    {
      'icon': Icons.psychology,
      'title': 'مرحباً بك في ProFocus',
      'desc': 'تطبيقك الشخصي للإنتاجية والتركيز. حقق أهدافك خطوة بخطوة.',
      'color': AppTheme.primaryPurple,
    },
    {
      'icon': Icons.check_circle_outline,
      'title': 'نظم مهامك',
      'desc': 'أضف مهامك اليومية، تابع تقدمك، واكمل أهدافك بسهولة.',
      'color': AppTheme.accentGreen,
    },
    {
      'icon': Icons.timer_outlined,
      'title': 'جلسات تركيز',
      'desc': 'استخدم تقنية Pomodoro للتركيز المكثف مع فترات راحة ذكية.',
      'color': AppTheme.accentOrange,
    },
    {
      'icon': Icons.emoji_events_outlined,
      'title': 'اكسب الإنجازات',
      'desc': 'أكمل التحديات واكسب الإنجازات لتبقى متحفزاً دائماً.',
      'color': AppTheme.accentPink,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isNamePage = _currentPage == _pages.length;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: isNamePage
                  ? _buildNamePage()
                  : PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) => setState(() => _currentPage = index),
                      itemCount: _pages.length,
                      itemBuilder: (context, index) {
                        final page = _pages[index];
                        return Padding(
                          padding: const EdgeInsets.all(40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 140,
                                height: 140,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      (page['color'] as Color).withOpacity(0.3),
                                      (page['color'] as Color).withOpacity(0.1),
                                    ],
                                  ),
                                ),
                                child: Icon(
                                  page['icon'] as IconData,
                                  color: page['color'] as Color,
                                  size: 64,
                                ),
                              ).animate().scale(delay: 100.ms),
                              const SizedBox(height: 40),
                              Text(
                                page['title'] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ).animate().fadeIn(delay: 200.ms).slideY(),
                              const SizedBox(height: 16),
                              Text(
                                page['desc'] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 16,
                                  height: 1.6,
                                ),
                              ).animate().fadeIn(delay: 300.ms).slideY(),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  if (!isNamePage)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length + 1, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentPage == index ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _currentPage == index
                                ? AppTheme.primaryPurple
                                : AppTheme.textMuted,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  const SizedBox(height: 32),
                  GestureDetector(
                    onTap: () {
                      if (_currentPage < _pages.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      } else if (_currentPage == _pages.length - 1) {
                        setState(() => _currentPage = _pages.length);
                      } else {
                        if (_nameController.text.isNotEmpty) {
                          context.read<SettingsProvider>().setUserName(_nameController.text);
                          context.read<SettingsProvider>().setOnboardingDone(true);
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => const MainNavigation()),
                          );
                        }
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryPurple, AppTheme.accentPink],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryPurple.withOpacity(0.4),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isNamePage ? 'ابدأ الآن' : (_currentPage < _pages.length - 1 ? 'التالي' : 'التالي'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            isNamePage ? Icons.play_arrow : Icons.arrow_forward,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNamePage() {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppTheme.accentCyan.withOpacity(0.3),
                  AppTheme.accentCyan.withOpacity(0.1),
                ],
              ),
            ),
            child: const Icon(
              Icons.person,
              color: AppTheme.accentCyan,
              size: 64,
            ),
          ).animate().scale(),
          const SizedBox(height: 40),
          const Text(
            'ما اسمك؟',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().slideY(),
          const SizedBox(height: 16),
          const Text(
            'سنستخدم اسمك لتخصيص تجربتك في التطبيق',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 16,
              height: 1.6,
            ),
          ).animate().fadeIn(delay: 100.ms),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.primaryPurple.withOpacity(0.3)),
            ),
            child: TextField(
              controller: _nameController,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              decoration: const InputDecoration(
                hintText: 'اكتب اسمك هنا',
                hintStyle: TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 18,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 20),
              ),
            ),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
    );
  }
}
