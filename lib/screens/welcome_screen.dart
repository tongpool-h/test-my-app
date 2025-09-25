import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 249, 180),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Section
            const SizedBox(
              height: 20.0,
            ),
            const CircleAvatar(
              radius: 53.0,
              backgroundColor: Colors.amber,
              child: CircleAvatar(
                radius: 50.0,
                backgroundImage: AssetImage('lib/images/profile.jpg'),
              ),
            ),

            // Name Section
            const SizedBox(
              height: 10.0,
            ),
            const Text(
              "John Doe",
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            const SizedBox(
              height: 5.0,
            ),
            const Text(
              "Flutter Developer, Mobile App Enthusiast, Tech Blogger",
              style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                  fontStyle: FontStyle.italic),
            ),

            // Button Section
            const SizedBox(
              height: 20.0,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 5, 203, 121),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30.0,
                  vertical: 12.0,
                ),
              ),
              onPressed: () {},
              child: const Text("Get Started"),
            ),
          ],
        ),
      ),
    );
  }
}
