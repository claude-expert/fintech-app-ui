import 'package:fintech_flutter_ui/features/fintech/presentation/pages/home_page.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/pages/my_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    int selectedIndex = 0;

    final List<Widget> pages = [HomePage(), MyCard()];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 91, 149),

      body: pages[selectedIndex],

      bottomNavigationBar: BottomAppBar(
        // height: 110.h,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tabItem(Icons.home, 'Home', selectedIndex, 0),

            tabItem(Icons.credit_card, 'My Card', selectedIndex, 1),

            FloatingActionButton(
              mini: true,
              backgroundColor: const Color.fromARGB(255, 19, 91, 149),
              shape: CircleBorder(),
              onPressed: () {},
              child: Icon(Icons.qr_code_scanner, color: Colors.white),
            ),

            tabItem(Icons.bar_chart, 'Activity', selectedIndex, 3),

            tabItem(Icons.person, 'Profile', selectedIndex, 4),
          ],
        ),
      ),
    );
  }

  Widget tabItem(IconData icon, String label, int index, int selectedIndex) =>
      IconButton(
        onPressed: () {},
        icon: Column(
          children: [
            IconButton(
              onPressed: () {},
              icon: Column(
                children: [
                  Icon(
                    icon,
                    color: selectedIndex == index ? Colors.black : Colors.grey,
                  ),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: selectedIndex == index
                          ? Theme.of(context).primaryColor
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
