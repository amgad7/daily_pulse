import 'package:daily_pulse/core/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCategoryItemWidget extends StatelessWidget {
  final String title;
  final Function() onTap;
  const CustomCategoryItemWidget({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 6),

          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffE9EEFA), width: 1),
            borderRadius: BorderRadius.circular(56.r),
            color: Colors.transparent,
          ),
          child: Text(title, style: AppTextStyle.black14SemiBold),
        ),
      ),
    );
  }
}
