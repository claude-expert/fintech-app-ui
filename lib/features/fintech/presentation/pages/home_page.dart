import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/action_buttons.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/credit_card.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/transaction_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 91, 149),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back!',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        'David Chibueze',
                        style: TextStyle(
                          fontSize: 28.sp,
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
                    margin: EdgeInsets.only(top: 150.h),
                    color: Colors.white,

                    child: Column(
                      children: [
                        SizedBox(height: 100.h),

                        ActionButtons(),

                        SizedBox(height: 50.h),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Today, Aug 20',
                                    style: TextStyle(fontSize: 15.sp),
                                  ),

                                  Text(
                                    'Recent Transactions',
                                    style: TextStyle(fontSize: 15.sp),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20.h),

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
    );
  }
}
