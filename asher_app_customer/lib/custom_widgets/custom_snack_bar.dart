import 'package:flutter/material.dart';

void customSnackBar(BuildContext context, String message,
    {Color color = const Color.fromARGB(255, 62, 158, 66),
    Color messageColor = Colors.white}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      backgroundColor: color,
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12.0,
          color: messageColor,
        ),
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}
