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
    const Center(child: Text('Map Screen')),
    const FavoriteTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: tabs[currentindex],

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add, size: 32),
      ),

      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        clipBehavior: Clip.antiAlias,
        color: AppTheme.primarylight,
        child: BottomNavigationBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          currentIndex: currentindex,
          onTap: (index) {
            setState(() {
              currentindex = index;
            });
          },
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
              label: 'Map',
              icon: NavBarIcon(
                imageName: 'search',
                color: Colors.white.withOpacity(0.5),
              ),
              activeIcon: const NavBarIcon(
                imageName: 'search',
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
      ),
    );
  }
}
