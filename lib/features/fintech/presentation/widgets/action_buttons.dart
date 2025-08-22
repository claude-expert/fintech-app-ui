import 'package:fintech_flutter_ui/core/utils/screen_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w),
      child: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(sr(10)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildButton(icon: Icons.account_balance, title: 'Deposit'),

            _buildButton(icon: Icons.swap_horiz, title: 'Transfer'),

            _buildButton(icon: Icons.attach_money, title: 'Withdraw'),

            _buildButton(icon: Icons.apps, title: 'More'),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({required IconData icon, required String title}) =>
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton.outlined(onPressed: () {}, icon: Icon(icon)),

          SizedBox(height: 8.h),

          Text(
            title,
            style: TextStyle(color: Colors.black, fontSize: 13.sp),
          ),
        ],
      );
}
