import 'package:flutter/material.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

void showMessage({String? message, BuildContext? context}) {
  ScaffoldMessenger.of(context!).showSnackBar(SnackBar(
      content: Text(
        message!,
        style: TextStyle(color: white),
      ),
      backgroundColor: primaryColor));
}

void showMessageConnectionLost({String? message, BuildContext? context}) {
  ScaffoldMessenger.of(context!).showSnackBar(SnackBar(
      content: Text(
        message!,
        style: TextStyle(
            color: white,
            fontFamily: 'HelveticaNeue Light',
            fontWeight: FontWeight.w300),
      ),
      backgroundColor: red));
}