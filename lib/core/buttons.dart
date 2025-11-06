import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class greenButton extends StatelessWidget {
  final String text; // النص اللي هيتغير في كل صفحة
  final VoidCallback? onPressed; // دالة الضغط (اختياري)

  const greenButton({
    Key? key,
    required this.text,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 331.w,    
      height: 48.01.h,    
      child: ElevatedButton(
        onPressed: onPressed, 
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 19.sp, // حجم خط متجاوب

          ),
        ),
      ),
    );
  }
}
