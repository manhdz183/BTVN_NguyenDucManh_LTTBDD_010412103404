import 'package:flutter/material.dart';
import '../data/onboarding_data.dart';
import 'forget_password_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentIndex = 0;

  void nextPage() {
    if (_currentIndex < onboardingData.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void previousPage() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  void finishOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ForgetPasswordScreen(data: null,)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = onboardingData[_currentIndex];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(item.image, height: 220),
            const SizedBox(height: 30),
            Text(
              item.title,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              item.description,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentIndex > 0)
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: previousPage,
                  )
                else
                  const SizedBox(width: 48),

                ElevatedButton(
                  onPressed: _currentIndex == onboardingData.length - 1
                      ? finishOnboarding
                      : nextPage,
                  child: Text(
                    _currentIndex == onboardingData.length - 1
                        ? "Get Started"
                        : "Next",
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
