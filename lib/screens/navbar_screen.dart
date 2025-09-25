import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:my_app/screens/home_screen.dart';
import 'package:my_app/screens/welcome_screen.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {

  int _selectedIndex = 0;

  final _pages = [
    WelcomeScreen(),
    HomeScreen(),
    Center(child: Text('Search Screen')),
    Center(child: Text('Profile Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      // Curved Nav Bar
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Colors.blueAccent,
        animationDuration: const Duration(milliseconds: 300),
        animationCurve: Curves.easeInOut,
        height: 65,
        buttonBackgroundColor: Colors.blueAccent,
        items: const [
           Icon(Icons.home, size: 30, color: Colors.white,),
           Icon(Icons.notifications, size: 30, color: Colors.white,),
           Icon(Icons.search, size: 30,color: Colors.white,),
           Icon(Icons.person, size: 30,color: Colors.white,),
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

      ),

    );
  }
}

