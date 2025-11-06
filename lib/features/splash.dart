import 'package:flutter/material.dart';
import 'package:to_do_list/core/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: palette.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/forSplashPage.png", width: 334.w, height: 433.h),
          Text(
            "TODO",
            style: TextStyle(
              fontSize: 36.sp,
              color: palette.darkGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
