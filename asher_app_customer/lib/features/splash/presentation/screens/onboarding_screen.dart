import 'package:asher_app_customer/core/helpers/navigator_helper.dart';
import 'package:asher_app_customer/core/helpers/sizer_hleper.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';
import 'package:asher_app_customer/features/primary/presentation/screens/primary_screen.dart';
import 'package:asher_app_customer/features/splash/presentation/widgets/onboarding_page_widget.dart';

import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      image:
          'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=600',
      title: 'اطلب بسهولة',
      description: 'كل وجباتك المفضلة بين يديك بخطوات بسيطة.',
      color: AppColors.primary,
    ),
    OnboardingItem(
      image:
          'https://images.pexels.com/photos/616401/pexels-photo-616401.jpeg?auto=compress&cs=tinysrgb&w=600',
      title: 'توصيل سريع',
      description: 'يصلك طلبك بأسرع وقت وأفضل جودة.',
      color: AppColors.primary,
    ),
    OnboardingItem(
      image:
          'https://images.pexels.com/photos/210990/pexels-photo-210990.jpeg?auto=compress&cs=tinysrgb&w=600',
      title: 'خيارات دفع مرنة',
      description: 'اختر طريقة الدفع الأنسب لك بكل راحة.',
      color: AppColors.primary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // محتوى الصفحة         // أزرار التنقل
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // زر التخطي (يظهر في جميع الصفحات عدا الأخيرة)
                  if (_currentPage < _onboardingItems.length - 1)
                    TextButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          _onboardingItems.length - 1,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      },
                      child: const Text(
                        'تخطي',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 48),

                  // زر التالي أو ابدأ الآن
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage == _onboardingItems.length - 1) {
                        // الانتقال إلى الشاشة الرئيسية
                        NavigatorHelper.pushReplacement(PrimaryScreen());
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _onboardingItems[_currentPage].color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      _currentPage == _onboardingItems.length - 1
                          ? 'ابدأ الآن'
                          : 'التالي',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: SizerHelper.h(context, 80),
              child: PageView.builder(
                controller: _pageController,
                itemCount: _onboardingItems.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    item: _onboardingItems[index],
                    backgroundColor: _onboardingItems[index].color,
                  );
                },
              ),
            ),

            // مؤشر الصفحات
            Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _onboardingItems.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: Colors.white,
                  dotColor: Colors.white.withOpacity(0.4),
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 8,
                  expansionFactor: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
