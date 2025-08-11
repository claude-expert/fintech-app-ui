import 'package:fintech_flutter_ui/core/common/theme/app_color.dart';
import 'package:fintech_flutter_ui/core/constants/app_string.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/action_btns.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/credit_card.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/transaction_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackgroundColor,

      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.welcome,
                        style: TextStyle(color: AppColor.white),
                      ),

                      Text(
                        'David Chibueze',
                        style: TextStyle(
                          color: AppColor.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),

                  Spacer(),

                  IconButton.outlined(
                    onPressed: () {},
                    icon: Icon(Icons.notifications),
                    color: AppColor.white,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 165),
                    color: AppColor.white,
                    child: Column(
                      children: [
                        SizedBox(height: 110),

                        ActionBtns(),

                        SizedBox(height: 30),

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
              onPressed: () {},
              icon: Column(
                children: [
                  Icon(Icons.home),
                  Text('Home', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: Column(
                children: [
                  Icon(Icons.credit_card),
                  Text('My Card', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),

            FloatingActionButton(
              onPressed: () {},
              backgroundColor: Color.fromARGB(255, 16, 80, 98),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(Icons.qr_code_scanner, color: Colors.white),
            ),

            IconButton(
              onPressed: () {},
              icon: Column(
                children: [
                  Icon(Icons.bar_chart),
                  Text('Activity', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: Column(
                children: [
                  Icon(Icons.person),
                  Text('Profile', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
