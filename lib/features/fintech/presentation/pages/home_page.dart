import 'package:fintech_flutter_ui/core/utils/screen_sizer.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/action_buttons.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/credit_card.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/transaction_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 91, 149),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back!',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        'David Chibueze',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  IconButton.outlined(
                    onPressed: () {},
                    icon: Icon(
                      Icons.notifications,
                      color: Colors.white,
                      // size: 30,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 150),
                    color: Colors.white,

                    child: Column(
                      children: [
                        SizedBox(height: 100),

                        ActionButtons(),

                        SizedBox(height: 50),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Today, Aug 20',
                                    style: TextStyle(fontSize: 15),
                                  ),

                                  Text(
                                    'Recent Transactions',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),

                        TransactionList(),
                      ],
                    ),
                  ),

                  Positioned(top: 20, left: 25, right: 25, child: CreditCard()),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () => setState(() => _selectedIndex = 0),
              icon: Column(
                children: [
                  Icon(Icons.home),
                  Text('Home', style: TextStyle(fontSize: 10)),
                ],
              ),
              selectedIcon: Icon(Icons.home_outlined),
            ),
            IconButton(
              onPressed: () => setState(() => _selectedIndex = 0),
              icon: Column(
                children: [
                  Icon(Icons.credit_card),
                  Text('My Cards', style: TextStyle(fontSize: 10)),
                ],
              ),
              selectedIcon: Icon(Icons.credit_card_outlined),
            ),

            FloatingActionButton(
              shape: CircleBorder(),
              backgroundColor: const Color.fromARGB(255, 19, 91, 149),
              onPressed: () {},
              child: Icon(Icons.qr_code_scanner, color: Colors.white),
            ),

            IconButton(
              onPressed: () => setState(() => _selectedIndex = 0),
              icon: Column(
                children: [
                  Icon(Icons.home),
                  Text('Activity', style: TextStyle(fontSize: 10)),
                ],
              ),
              selectedIcon: Icon(Icons.home_outlined),
            ),
            IconButton(
              onPressed: () => setState(() => _selectedIndex = 0),
              icon: Column(
                children: [
                  Icon(Icons.person),
                  Text('Profile', style: TextStyle(fontSize: 10)),
                ],
              ),
              selectedIcon: Icon(Icons.person_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
