import 'package:fintech_flutter_ui/core/constants/app_image_url.dart';
import 'package:fintech_flutter_ui/core/utils/screen_sizer.dart';
import 'package:fintech_flutter_ui/features/fintech/presentation/widgets/credit_card.dart';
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

              CreditCard(),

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
