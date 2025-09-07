import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/themes/app_colors.dart';

class BaseButton extends StatelessWidget {
  BaseButton({
    super.key,
    required this.onTap,
    required this.widget,
    required this.borderRadius,
    this.buttonColor,
  });

  Function() onTap;
  Widget widget;
  Color? buttonColor;
  bool isLoading = false;
  double borderRadius;
  Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor ?? Colors.transparent),
      ),
      child: MaterialButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        height: 40,
        minWidth: (MediaQuery.sizeOf(context).width) - 30,
        color: buttonColor ?? AppColors.primary,
        onPressed: onTap,
        child: widget,
      ),
    );
  }
}
