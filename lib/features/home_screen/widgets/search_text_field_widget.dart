import 'package:daily_pulse/core/routing/app_routes.dart';
import 'package:daily_pulse/core/widgets/custom_text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SearchTextFieldWidget extends StatefulWidget {
  const SearchTextFieldWidget({super.key});

  @override
  State<SearchTextFieldWidget> createState() => _SearchTextFieldWidgetState();
}

class _SearchTextFieldWidgetState extends State<SearchTextFieldWidget> {
  bool showTextFormField = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showTextFormField
            ? CustomTextField(width: 200.w, hintText: "Search".tr(),onFieldSubmitted:(value) {
              GoRouter.of(context).pushNamed(AppRoutes.searchResultScreen,
                extra: value ,
              );
            } ,)
            : SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              showTextFormField = !showTextFormField;
            });
          },
          icon: Icon(Icons.search),
        ),
      ],
    );
  }
}
