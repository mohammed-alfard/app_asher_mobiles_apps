import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/helpers/sizer_hleper.dart';
import 'package:asher_app_customer/custom_widgets/custom_circle_progress.dart';
import 'dart:io' show Platform;

class NativeLoader extends StatelessWidget {
  const NativeLoader({super.key});

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const CircularProgressIndicator(
        backgroundColor: Colors.white,
      ); // or your CustomCircleProgress
    }

    if (Platform.isIOS) {
      return Container(
        width: SizerHelper.w(context, 20),
        height: SizerHelper.w(context, 20),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: const CupertinoActivityIndicator(radius: 20, animating: true),
      );
    } else {
      return const CustomCircleProgress();
    }
  }
}
