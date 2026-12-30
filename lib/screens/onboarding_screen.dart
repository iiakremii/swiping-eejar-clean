import 'package:flutter/material.dart';
import 'swipe/swipe_screen.dart';

/// OnboardingScreen displays a multi-page onboarding flow with illustrations and titles.
/// Each page is defined by _OnboardingData and can be customized for image and layout.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

/// Data model for a single onboarding page.
class _OnboardingData {
  final String image;
  final String titleImage;
  final String subtitleImage;
  final double titleImageHeight;
  final double subtitleImageHeight;
  final double mainImageHeight;
  // Add logo size and top padding if you want per-screen control
  // final double logoHeight;
  // final double logoTopPadding;

  const _OnboardingData({
    required this.image,
    required this.titleImage,
    required this.subtitleImage,
    required this.titleImageHeight,
    required this.subtitleImageHeight,
    required this.mainImageHeight,
    // this.logoHeight = 32,
    // this.logoTopPadding = 24,
  });
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // To change the size of any image or padding for a specific screen,
  // just update the values below for that screen's _OnboardingData.
  final List<_OnboardingData> data = [
    _OnboardingData(
      image: 'assets/images/onboardingim1.png',
      titleImage: 'assets/images/onboardingtitle1.png',
      subtitleImage: 'assets/images/onboardingsubtitle1.png',
      titleImageHeight: 70, // Change this to set the title image height for screen 1
      subtitleImageHeight: 20, // Change this to set the subtitle image height for screen 1
      mainImageHeight: 0.30, // Change this to set the main illustration height (as a fraction of screen height) for screen 1
      // logoHeight: 32, // Uncomment and set for per-screen logo size
      // logoTopPadding: 24, // Uncomment and set for per-screen logo top padding
    ),
    _OnboardingData(
      image: 'assets/images/onboardingim2.png',
      titleImage: 'assets/images/onboardingtitle2.png',
      subtitleImage: 'assets/images/onboardingsubtitle2.png',
      titleImageHeight: 120, // Change this for screen 2
      subtitleImageHeight: 30, // Change this for screen 2
      mainImageHeight: 0.30, // Change this for screen 2
    ),
    _OnboardingData(
      image: 'assets/images/onboardingim3.png',
      titleImage: 'assets/images/onboardingtitle3.png',
      subtitleImage: 'assets/images/onboardingsubtitle3.png',
      titleImageHeight: 100, // Change this for screen 3
      subtitleImageHeight: 27, // Change this for screen 3
      mainImageHeight: 0.30, // Change this for screen 3
    ),
  ];

  /// Updates the current page index when the user swipes between onboarding pages.
  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // To change the top padding above the logo, adjust the value below
            const SizedBox(height: 24),
            Center(
              child: Image.asset(
                'assets/icons/eejar_logo.png',
                height: 32, // Change this to set the logo size globally
                fit: BoxFit.contain,
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: data.length,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) {
                  // Each onboarding page is built from _OnboardingData
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Main illustration image for this screen
                        Image.asset(
                          data[index].image,
                          height: size.height * data[index].mainImageHeight, // Change mainImageHeight in data to adjust this
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 32), // Space between main image and title image
                        // Title image for this screen
                        Image.asset(
                          data[index].titleImage,
                          height: data[index].titleImageHeight, // Change titleImageHeight in data to adjust this
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 24), // Space between title and subtitle image
                        // Subtitle image for this screen
                        Image.asset(
                          data[index].subtitleImage,
                          height: data[index].subtitleImageHeight, // Change subtitleImageHeight in data to adjust this
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 10), // Space between subtitle image and dots
                      ],
                    ),
                  );
                },
              ),
            ),
            // Dots indicator for onboarding pages
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                data.length,
                    (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? const Color(0xFFFF5A5F) : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            // Action buttons for sign up and login
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Add navigation to signup screen
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF121721),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      child: const Text('Inscription'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const HomeScreen()),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF121721),
                        side: const BorderSide(color: Color(0xFF121721), width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      child: const Text('Connexion'),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}