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
