import 'package:evently_app/nav_bar_icon.dart';
import 'package:flutter/material.dart';
import 'package:evently_app/app_theme.dart';
import 'package:evently_app/tabs/favorite/favorite_tab.dart';
import 'package:evently_app/tabs/home/home_tab.dart';
import 'package:evently_app/tabs/profile/profile_tab.dart';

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
      extendBody: true,
      body: tabs[currentindex],

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primarylight,
        shape: const CircleBorder(
          side: BorderSide(color: Colors.white, width: 4),
        ),
        child: const Icon(Icons.add, size: 32, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: AppTheme.primarylight,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withOpacity(0.5),
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: NavBarIcon(
              imageName: 'home',
              color: Colors.white.withOpacity(0.5),
            ),
            activeIcon: const NavBarIcon(
              imageName: 'home_active',
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            label: 'Favorite',
            icon: NavBarIcon(
              imageName: 'favorite',
              color: Colors.white.withOpacity(0.5),
            ),
            activeIcon: const NavBarIcon(
              imageName: 'favorite_active',
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            label: 'Profile',
            icon: NavBarIcon(
              imageName: 'profile',
              color: Colors.white.withOpacity(0.5),
            ),
            activeIcon: const NavBarIcon(
              imageName: 'profile_active',
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
