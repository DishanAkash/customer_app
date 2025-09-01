import 'package:flutter/material.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

Widget customButton(
    {VoidCallback? tap,
      String? text,
      BuildContext? context}) {
  return GestureDetector(
    onTap: tap,
    child: Container(
      height: 35,
      width: 80,
      margin: const EdgeInsets.symmetric(vertical: 15),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              lowGray,
              grey.withOpacity(0.3),

            ],
            begin: FractionalOffset.centerLeft,
            end: FractionalOffset.centerRight,
            stops: const [0.1, 1],
            tileMode: TileMode.clamp,
          ),
          borderRadius: BorderRadius.circular(12)),
      // width: MediaQuery.of(context).size.width,
      child: Text(
        text!,
        style: TextStyle(color: white, fontSize: 12),
      ),
    ),
  );
}
Widget submitButton(
    {VoidCallback? tap,
      String? text,
      BuildContext? context}) {
  return GestureDetector(
    onTap: tap,
    child: Container(
      height: 48,
      margin: const EdgeInsets.symmetric(vertical: 15),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              buttonColorTwo,
              pink,
            ],
            begin: FractionalOffset.centerLeft,
            end: FractionalOffset.centerRight,
            stops: const [0.1, 1],
            tileMode: TileMode.clamp,
          ),
          borderRadius: BorderRadius.circular(8)),
      // width: MediaQuery.of(context).size.width,
      child: Text(
        text!,
        style: TextStyle(color: white, fontSize: 18),
      ),
    ),
  );
}

