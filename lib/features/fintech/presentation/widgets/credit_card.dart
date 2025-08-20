import 'package:fintech_flutter_ui/core/constants/app_image_url.dart';
import 'package:flutter/material.dart';

class CreditCard extends StatelessWidget {
  const CreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(20),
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
                      top: 20,
                      left: 20,

                      child: Image.asset(
                        AppImageUrl.chip,
                        color: Colors.white,
                        fit: BoxFit.cover,
                        height: 35,
                        width: 35,
                      ),
                    ),

                    Positioned(
                      top: 28,
                      left: 70,

                      child: Image.asset(
                        AppImageUrl.wifi1,
                        color: Colors.white,
                        fit: BoxFit.cover,
                        height: 18,
                        width: 18,
                      ),
                    ),

                    Positioned(
                      bottom: 10,
                      left: 20,

                      child: Text(
                        '**** **** **** 1828',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                width: double.infinity,
                color: const Color.fromARGB(255, 19, 91, 149),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      '\$10,302.00',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.white.withValues(alpha: 0.7),
                        ),

                        Transform.translate(
                          offset: Offset(-10, 0),
                          child: CircleAvatar(
                            radius: 15,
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
