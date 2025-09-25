import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _selectedIndex = 0;

  List<Widget> screens = [
    const Center(child: Text('Home Page')),
    const Center(child: Text('Favorites Page')),
    const Center(child: Text('Settings Page')),
    const Center(child: Text('Profile Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 242, 151, 48),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: const Icon(
          Icons.menu,
          size: 30.0,
          color: Colors.black,
        ),

        //Title
        title: const Text(
          'My App',
          style: TextStyle(
            fontSize: 30.0,
            fontWeight: FontWeight.w700,
            color: Colors.amber,
          ),
        ),

        // Action
        actions: [
          IconButton(
            onPressed: () {
              print("Press Icon Search");
            },
            icon: const Icon(
              Icons.search,
              size: 30.0,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 5.0,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.exit_to_app,
              size: 30.0,
              color: Colors.white,
            ),
          ),
        ],
      ),

      //Body
      body: screens[_selectedIndex], // screens[0]
    
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        // backgroundColor: Colors.red,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,

        currentIndex: _selectedIndex,
        

        onTap: (index){
          setState(() {
            _selectedIndex = index;
          });
        },


        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, ),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, ),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, ),
            label: 'Profile',
          ),
        ],

        backgroundColor: const Color.fromARGB(255, 236, 172, 255),
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 18.0,
        unselectedFontSize: 15.0,
        showUnselectedLabels: true,
        showSelectedLabels: true,

      ),
    
    );
  }
}
