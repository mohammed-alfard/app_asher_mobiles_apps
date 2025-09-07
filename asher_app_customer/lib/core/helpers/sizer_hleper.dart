import 'package:flutter/material.dart';

class SizerHelper {
  static double get designWidth => 390;
  static double get designHeight => 853;
  static Size get designSize => Size(designWidth, designHeight);

  /// Returns the percentage of the screen width
  static double w(BuildContext context, double percent) {
    return MediaQuery.of(context).size.width * (percent / 100.0);
  }

  /// Returns the percentage of the screen height
  static double h(BuildContext context, double percent) {
    return MediaQuery.of(context).size.height * (percent / 100.0);
  }

  /// Returns the responsive font size based on screen width
  static double sp(BuildContext context, double fontSize) {
    final double scale = MediaQuery.of(context).size.width / designWidth;
    return fontSize * scale;
  }

  /// Calculates and returns the desired responsive height of a widget
  static double getWidgetHeight(BuildContext context, double height) {
    final double ogHeight = (height * 100) / designHeight;
    return MediaQuery.sizeOf(context).height * (ogHeight / 100);
  }

  /// Calculates and returns the desired responsive width of a widget
  static double getWidgetWidth(BuildContext context, double width) {
    final double ogWidth = (width * 100) / designWidth;
    return MediaQuery.sizeOf(context).width * (ogWidth / 100);
  }

  /// Calculates and returns the desired responsive size of a widget
  static Size getWidgetSize(BuildContext context, double width, double height) {
    final Size size = MediaQuery.sizeOf(context);

    final double ogWidth = (width * 100) / designWidth;
    final double ogHeight = (height * 100) / designHeight;

    final double responsiveWidth = size.width * (ogWidth / 100);
    final double responsiveHeight = size.height * (ogHeight / 100);

    return Size(responsiveWidth, responsiveHeight);
  }


  /// Returns the actual size of a rendered widget using its context.
  /// Make sure to call this **after layout** (e.g., inside a `postFrameCallback`).
  static Size? getWidgetRenderSize(BuildContext context) {
    final RenderBox? renderObject =
          context.findRenderObject() as RenderBox?;
     if (renderObject is RenderBox && renderObject.hasSize) {
      return renderObject.size;
    }
    return null;
  }

}