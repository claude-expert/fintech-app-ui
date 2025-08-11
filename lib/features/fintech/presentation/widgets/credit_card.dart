import 'package:fintech_flutter_ui/core/common/theme/app_color.dart';
import 'package:fintech_flutter_ui/core/constants/app_image_url.dart';
import 'package:flutter/material.dart';

class CreditCard extends StatelessWidget {
  const CreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                color: Colors.black,
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Image.asset(
                        AppImageUrl.chip,
                        height: 40,
                        width: 40,
                        color: AppColor.white,
                      ),
                    ),

                    Positioned(
                      top: 25,
                      left: 70,
                      child: Image.asset(
                        AppImageUrl.wifi1,
                        height: 20,
                        width: 20,
                        color: AppColor.white,
                      ),
                    ),

                    Positioned(
                      bottom: 16,
                      left: 16,
                      child: Text(
                        '**** **** **** 1234',
                        style: TextStyle(color: AppColor.white, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                color: AppColor.scaffoldBackgroundColor,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$10,250.00',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),

                    Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.white.withOpacity(0.9),
                        ),

                        Transform.translate(
                          offset: Offset(-10, 0),
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
