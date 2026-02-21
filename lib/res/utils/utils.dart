import 'package:todo/res/color/app_color.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class Utils {
  /// Get current screen size dynamically
  static double get height => Get.size.height;
  static double get width => Get.size.width;

  /// Vertical spacing
  static SizedBox vSpacer(double height) => SizedBox(height: height);

  /// Horizontal spacing
  static SizedBox hSpacer(double width) => SizedBox(width: width);

  /// Change focus between fields
  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  /// Bottom toast
  static void toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.primaryColor,
      textColor: Colors.white,
    );
  }

  /// Center toast
  static void toastMessageCenter(String message) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.CENTER,
      backgroundColor: AppColors.primaryColor,
      textColor: Colors.white,
    );
  }

  /// Top toast
  static void toastMessageTop(String message) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.TOP,
      backgroundColor: AppColors.primaryColor,
      textColor: Colors.white,
    );
  }

  /// Success toast (green)
  static void toastMessageSuccessful(String message) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.TOP,
      backgroundColor: AppColors.greenTextColor,
      textColor: Colors.white,
    );
  }

  /// Circular loading indicator
  static Widget circularIndicator() {
    return const Center(
      child: SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 3,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
