import 'package:fintech_flutter_ui/features/fintech/presentation/pages/activity_page.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/pages/floating_page.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/pages/home_page.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/pages/my_card.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/pages/profile_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  runApp(const MyApp());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(),
      MyCard(),
      FloatingPage(),
      ActivityPage(),
      ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 91, 149),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomAppBar(
        // height: 90.h,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tabItem(Icons.home, 'Home', selectedIndex, 0),

            tabItem(Icons.credit_card, 'My Card', selectedIndex, 1),

            FloatingActionButton(
              backgroundColor: const Color.fromARGB(255, 19, 91, 149),
              shape: CircleBorder(),
              onPressed: () => onTabTapped(2),
              child: Icon(Icons.qr_code_scanner, color: Colors.white),
            ),

            tabItem(Icons.bar_chart, 'Activity', selectedIndex, 3),

            tabItem(Icons.person, 'Profile', selectedIndex, 4),
          ],
        ),
      ),
    );
  }

  Widget tabItem(IconData icon, String label, int selectedIndex, int index) {
    final isSelected = selectedIndex == index;

    return InkWell(
      onTap: () => onTabTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.black : Colors.grey),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
}
