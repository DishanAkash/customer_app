import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/snack_bar.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}
String? networkType;
StreamSubscription? subscription;
bool passwordVisible = false;
class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController _otp = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _otp.clear();
    _password.clear();
    super.dispose();
  }

  @override
  void initState() {
    passwordVisible = true;
    super.initState();
    subscription ==
        Connectivity()
            .onConnectivityChanged
            .listen((ConnectivityResult result) {
          if (result == ConnectivityResult.mobile ||
              result == ConnectivityResult.wifi) {
          } else {
            showMessageConnectionLost(
                message: translation(context).check_your_connection,
                context: context);
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: white,
        ),
          body: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                child: Container(
                    height: height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          white,
                          lowGray.withOpacity(0.5),
                        ],
                        begin: FractionalOffset.topCenter,
                        end: FractionalOffset.bottomCenter,
                        stops: const [0.1, 1],
                        tileMode: TileMode.clamp,
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                              right: 15,
                            //  top: 90,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: Center(
                                    child: Image(
                                      width: width / 2.9,
                                      image: const AssetImage(
                                        'assets/images/password.png',
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 50,),
                                Text(
                                  translation(context).forgot,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: darkBlue,
                                      fontSize: 30,
                                      // fontWeight: FontWeight.w200
                                    ),
                                  ),
                                ),
                                Text(
                                  translation(context).password,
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
                                  height: 20,
                                ),
                                Container(
                                  height: height / 14.5,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: borderColor),
                                    borderRadius: BorderRadius.circular(10),
                                    color: white,
                                  ),
                                  child: TextFormField(
                                   // obscureText: passwordVisible,
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: black,
                                        fontSize: 15,
                                        letterSpacing: 0.5 ,
                                      ),
                                    ),
                                    controller: _otp,
                                    decoration: InputDecoration(
                                      contentPadding:
                                      const EdgeInsets.symmetric(vertical: 8.5),
                                      hintText: translation(context).otp,
                                      border: InputBorder.none,
                                      prefixIcon:  Icon(Icons.fingerprint_rounded,color: lowGray,),
                                      //fillColor: white
                                    ),
                                  ),
                                ),
                                Container(
                                  height: height / 14.5,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: borderColor),
                                    borderRadius: BorderRadius.circular(10),
                                    color: white,
                                  ),
                                  child: TextFormField(
                                    obscureText: passwordVisible,
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: black,
                                        //  fontSize: 38,
                                        // fontWeight: FontWeight.w700,
                                        // letterSpacing: 0.5 ,
                                      ),
                                    ),
                                    controller: _password,
                                    decoration: InputDecoration(
                                      contentPadding:
                                      const EdgeInsets.symmetric(vertical: 8.5),
                                      hintText: translation(context).password,
                                      border: InputBorder.none,
                                      prefixIcon:  Icon(Icons.lock,color: lowGray,),
                                      suffixIcon: IconButton(
                                        icon: Icon(passwordVisible
                                            ? Icons.visibility_off
                                            : Icons.visibility,color: lowGray,),
                                        onPressed: () {
                                          setState(
                                                () {
                                              passwordVisible = !passwordVisible;
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: height / 14.5,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: borderColor),
                                    borderRadius: BorderRadius.circular(10),
                                    color: white,
                                  ),
                                  child: TextFormField(
                                    obscureText: passwordVisible,
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: black,
                                      ),
                                    ),
                                    controller: _confirmPassword,
                                    decoration: InputDecoration(
                                      contentPadding:
                                      const EdgeInsets.symmetric(vertical: 8.5),
                                      hintText: translation(context).confirm_password,
                                      border: InputBorder.none,
                                      prefixIcon:  Icon(Icons.lock,color: lowGray,),
                                      suffixIcon: IconButton(
                                        icon: Icon(passwordVisible
                                            ? Icons.visibility_off
                                            : Icons.visibility,color: lowGray,),
                                        onPressed: () {
                                          setState(
                                                () {
                                              passwordVisible = !passwordVisible;
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 20.0,
                              right: 15,
                              left: 15,
                            ),
                            child: SizedBox(
                              width: 350,
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: pink,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        side: BorderSide(color: pink))),
                                onPressed: () async {},
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      translation(context).done,
                                      style: GoogleFonts.roboto(
                                        textStyle: TextStyle(
                                          color: white,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Icon(
                                      Icons.arrow_forward,
                                      color: white,
                                      size: 15,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              )
            ],
          )),
    );
  }
}