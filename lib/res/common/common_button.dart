import 'package:todo/res/color/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonButton extends StatelessWidget {
  final String title;
  final double width;
  final double? height;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isEnabled;
  final bool apiSucceed;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  // 🎨 Customizable colors
  final Color backgroundColor;
  final Color textColor;
  final Color loaderColor;

  const CommonButton({
    super.key,
    required this.title,
    required this.onTap,
    this.width = double.infinity,
    this.height,
    this.isLoading = false,
    this.apiSucceed = false,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    this.isEnabled = true,
    this.backgroundColor = AppColors.primaryColor, // default background
    this.textColor = AppColors.whiteColor, // default text
    this.loaderColor = AppColors.whiteColor, // default loader
  });

  @override
  Widget build(BuildContext context) {
    final bool showLoader = isLoading && isEnabled;

    return InkWell(
      onTap: isEnabled && !showLoader ? onTap : null,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: height ?? 0.08.sh,
        width: width,
        padding: padding,
        margin: margin,
        decoration: BoxDecoration(
          color: !isEnabled
              ? AppColors.greyTextLightColor
              : showLoader
              ? backgroundColor
              : backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: showLoader
              ? CircularProgressIndicator(color: loaderColor)
              : Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
