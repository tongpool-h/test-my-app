import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final List<PageViewModel> pages = [
    PageViewModel(
      title: 'Welcome to MyApp',
      body: 'This is the first page of the onboarding process.',
      image: const Center(child: Icon(Icons.mobile_friendly, size: 175.0)),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        bodyTextStyle: TextStyle(fontSize: 16.0),
      ),
    ),

    PageViewModel(
      title: 'Stay Connected',
      body: 'This is the second page of the onboarding process.',
      image: const Center(child: Icon(Icons.connect_without_contact, size: 175.0)),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        bodyTextStyle: TextStyle(fontSize: 16.0),
      ),
    ),

    PageViewModel(
      title: 'Get Started',
      body: 'This is the third page of the onboarding process.',
      image: const Center(child: Icon(Icons.start, size: 175.0)),
      decoration: const PageDecoration(
        titleTextStyle: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        bodyTextStyle: TextStyle(fontSize: 16.0),
      ),
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: IntroductionScreen(
        pages: pages,
        dotsDecorator: const DotsDecorator(
          color: Colors.blue,
          activeColor: Colors.red,
          size: Size(10.0, 10.0),
          activeSize: Size(15.0, 15.0),
          spacing: EdgeInsets.symmetric(horizontal: 4.0),
        ),

        showSkipButton: true,
        skip: const Text('Skip'),

        showNextButton: true,
        next: const Icon(Icons.arrow_forward),

        showDoneButton: true,
        done: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
        
        onDone: (){},
        curve: Curves.bounceOut,

      ),

    );
  }
}