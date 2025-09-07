import 'package:flutter/material.dart';

class AppInputDecoration {
  static OutlineInputBorder border([Color? color]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
          color: color ?? const Color.fromARGB(221, 195, 195, 195), width: 1.0),
    );
  }

  static OutlineInputBorder errorBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Colors.red, width: 1.0),
    );
  }

  static const TextStyle hintStyle = TextStyle(
    color: Color.fromARGB(255, 146, 146, 146),
  );

  static const Color defaultFillColor = Colors.white;
  static const Color perfixAndSuffirIconColor =  Color.fromARGB(221, 195, 195, 195);
}
