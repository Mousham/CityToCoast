// main_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:citytocoast/Home/Home.dart';

// import 'package:f/Home.dart';
// import 'pages/favourites_page.dart';
// import 'pages/notification_page.dart';
// import 'pages/chat_page.dart';
// import 'pages/profile_page.dart';

class CustomTab extends StatelessWidget {
  const CustomTab({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            activeIcon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.heart),
            activeIcon: Icon(CupertinoIcons.heart_fill),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bell),
            activeIcon: Icon(CupertinoIcons.bell_solid),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chat_bubble),
            activeIcon: Icon(CupertinoIcons.chat_bubble_fill),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            activeIcon: Icon(CupertinoIcons.person_fill),
            label: 'Profile',
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        // Here, we return the correct page for each tab index
        switch (index) {
          case 0:
            return const HomePage();
          case 1:
            return const HomePage();
          case 2:
            return const HomePage();
          case 3:
            return const HomePage();
          case 4:
            return const HomePage();
          default:
            return const SizedBox();
        }
      },
    );
  }
}