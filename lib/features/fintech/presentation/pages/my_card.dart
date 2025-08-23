import '../../../../core/constants/app_image_url.dart';
import '../../../../core/utils/screen_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('My Card', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton.outlined(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios_new, size: 29),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 20.w,
            vertical: 20.h,
          ),
          child: Column(
            children: [
              SizedBox(height: 20),

              BackCreditCard(),

              SizedBox(height: 20),

              FrontCard(),

              SizedBox(height: 20),

              TextButton.icon(
                style: ButtonStyle(
                  side: WidgetStatePropertyAll(
                    BorderSide(color: Colors.grey.shade100),
                  ),
                  fixedSize: WidgetStatePropertyAll(
                    Size(double.maxFinite, 55.h),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(sr(12)),
                    ),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.grey.shade100),
                  foregroundColor: WidgetStatePropertyAll(Colors.black),
                ),

                onPressed: () {},
                icon: Icon(Icons.add),
                label: Text(
                  'Add a new card',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BackCreditCard extends StatelessWidget {
  const BackCreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.sw,
      height: 200.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(sr(20)),
        color: Colors.black,
      ),
      child: Stack(
        children: [
          Positioned(
            top: 20.h,
            right: 10.h,
            bottom: 20.h,
            child: Image.asset(
              AppImageUrl.cardDesign,
              fit: BoxFit.cover,
              color: Colors.grey,
              width: 140.w,
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                        backgroundColor: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),

                Text(
                  'David Chibueze',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '**** **** **** 1828',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),

                    Text(
                      '23/09/2030',
                      style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FrontCard extends StatelessWidget {
  const FrontCard({super.key});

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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'David Chibueze',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          '23/09/2030',
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                      ],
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
