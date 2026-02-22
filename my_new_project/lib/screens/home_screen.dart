// TODO Implement this library.
import 'package:flutter/material.dart';
import 'package:my_new_project/nav_bar_icon.dart';
import 'package:my_new_project/tabs/favorite/favorite_tab.dart';
import 'package:my_new_project/tabs/home/home_tab.dart';
import 'package:my_new_project/tabs/profile/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;

  List<Widget> tabs = [
    const HomeTab(),
    const FavoriteTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: tabs[currentindex]),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: NavBarIcon(imageName: 'home'),
            activeIcon: NavBarIcon(imageName: 'home_active'),
          ),
          BottomNavigationBarItem(
            label: 'Favorite',
            icon: NavBarIcon(imageName: 'Favorite'),
            activeIcon: NavBarIcon(imageName: 'Favorite_active'),
          ),
          BottomNavigationBarItem(
            label: 'Profile',
            icon: NavBarIcon(imageName: 'Profile'),
            activeIcon: NavBarIcon(imageName: 'Profile_active'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}
