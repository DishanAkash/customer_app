import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/domain/services/auth_services.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  double _progressValue = 0.0;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _controller.forward();

    _controller.addListener(() {
      setState(() {
        _progressValue = _controller.value;
        if (_progressValue == 1.0) {
          Timer(const Duration(seconds: 1), () {
            Navigator.popAndPushNamed(context, '/logging');
          });
        }
      });
    });

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [white, lowGray.withOpacity(0.5)],
              begin: FractionalOffset.topCenter,
              end: FractionalOffset.bottomCenter,
              stops: const [0.2, 1],
              tileMode: TileMode.clamp,
            ),
          ),
          child: Center(
            child: Column
              (
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 80,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  translation(context).okidoki,
                  style: GoogleFonts.raleway(
                    textStyle: TextStyle(
                      color: darkBlue,
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5 ,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: 180,
                  child: LinearProgressIndicator(
                    value: _progressValue,
                    minHeight: 2,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(loadingRed),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
