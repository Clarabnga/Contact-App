import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:test_project/main.dart';


  void showStatusMessage(message, {bool isError = false}) {
    final context = navigatorKey.currentContext!;
    Flushbar(
      message: message,
      duration: const Duration(seconds: 2),
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
      icon: Icon(
        isError ? Icons.error_outline : Icons.check_circle_outline,
        color: Colors.white,
      ),
    ).show(context);
  }
