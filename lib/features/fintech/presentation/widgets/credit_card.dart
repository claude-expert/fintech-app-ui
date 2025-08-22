import 'package:fintech_flutter_ui/core/constants/app_image_url.dart';
import 'package:fintech_flutter_ui/core/utils/screen_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreditCard extends StatelessWidget {
  const CreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(sr(20)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(sr(20)),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                color: Colors.black,
                child: Stack(
                  children: [
                    Positioned(
                      top: 20.h,
                      left: 20.w,

                      child: Image.asset(
                        AppImageUrl.chip,
                        color: Colors.white,
                        fit: BoxFit.cover,
                        height: 35.h,
                        width: 35.w,
                      ),
                    ),

                    Positioned(
                      top: 28.h,
                      left: 70.w,

                      child: Image.asset(
                        AppImageUrl.wifi1,
                        color: Colors.white,
                        fit: BoxFit.cover,
                        height: 18.h,
                        width: 18.h,
                      ),
                    ),

                    Positioned(
                      bottom: 10.h,
                      left: 20.w,

                      child: Text(
                        '**** **** **** 1828',
                        style: TextStyle(color: Colors.white, fontSize: 20.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                width: double.infinity,
                color: const Color.fromARGB(255, 19, 91, 149),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      '\$10,302.00',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: sr(15),
                          backgroundColor: Colors.white.withValues(alpha: 0.7),
                        ),

                        Transform.translate(
                          offset: Offset(-10, 0),
                          child: CircleAvatar(
                            radius: sr(15),
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.8,
                            ),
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
