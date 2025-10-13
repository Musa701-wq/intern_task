import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intern_task/core/custom_nav_bar/nav_bar_controller.dart';
import 'package:intern_task/core/list_screen/list_screen.dart';

class BottomNav extends StatelessWidget {
  BottomNav({super.key});

  final NavBarController controller = Get.put(NavBarController());

  final List<Widget> _screens = [
    ListScreen(),
    Center(child: Text('Search Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Add Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Notifications Screen', style: TextStyle(fontSize: 24))),
    Center(child: Text('Profile Screen', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => _screens[controller.indexvalue.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.indexvalue.value,
          onTap: (index) {
            controller.indexvalue.value = index;
          },
          selectedItemColor: Colors.black,
          unselectedItemColor: Color(0xFF6185A9),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined),
              label: 'Add',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
