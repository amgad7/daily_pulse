import 'package:cached_network_image/cached_network_image.dart';
import 'package:daily_pulse/core/styles/app_text_style.dart';
import 'package:daily_pulse/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopHeadlineItemWidget extends StatelessWidget {
  final String title;
  final String ? imageUrl;
  final String date;
  final String authorName;
  const TopHeadlineItemWidget({
    super.key,
    required this.title,
    this.imageUrl,
    required this.date,
    required this.authorName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: CachedNetworkImage(
            imageUrl:
                imageUrl ??
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzesEme2q506k4ewF1ZR_upMlvC4RIJD2eXQ&s",
            height: 206.h,
            fit: BoxFit.fill,
            width: double.infinity,
          ),
        ),
        HeightSpace(16),
        Text(title, style: AppTextStyle.inter18SemiBold),
        HeightSpace(12),
        Row(
          children: [
            Text("$authorName . $date", style: AppTextStyle.inter14Regular),
          ],
        ),
      ],
    );
  }
}
