import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/domain/services/auth_services.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

String? networkType;
StreamSubscription? subscription;
bool passwordVisible = true;
bool isButtonEnabled = false;
bool _isLoading = false;

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void initState() {
    super.initState();
    _password.addListener(_textFieldListener);
   // _email.addListener(_textFieldEmailListener);
  }

  @override
  void dispose() {
    _password.dispose();
    _email.dispose();
    super.dispose();
  }

  void _textFieldListener() {
    setState(() {
      isButtonEnabled = _password.text.isNotEmpty ;
     // isButtonEnabled = _password.text.isNotEmpty && _email.text.isNotEmpty;
    });
  }


  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
          body: ModalProgressHUD(
            inAsyncCall: _isLoading,
            opacity: 0.5,
            progressIndicator: CircularProgressIndicator(
              color: loadingRed,
            ),
            child: CustomScrollView(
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
                  image: const DecorationImage(
                    image: AssetImage("assets/images/bg_city.png"),
                    alignment: Alignment.topCenter,
                    opacity: 0.4,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                          right: 15,
                          top: 90,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 20),
                              child: Center(
                                child: Image(
                                  width: width / 1.3,
                                  image: const AssetImage(
                                    'assets/images/lorry.png',
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              translation(context).welcome_to,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: darkBlue,
                                  fontSize: 30,
                                  // fontWeight: FontWeight.w200
                                ),
                              ),
                            ),
                            Text(
                              translation(context).okidoki,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: darkBlue,
                                  fontSize: 38,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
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
                                //obscureText: passwordVisible,
                                style: GoogleFonts.raleway(
                                  textStyle: TextStyle(
                                    color: black,
                                    fontSize: 15,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                controller: _email,
                                decoration: InputDecoration(
                                  contentPadding:
                                      const EdgeInsets.symmetric(vertical: 8.5),
                                  hintText: translation(context).username,
                                  border: InputBorder.none,
                                  prefixIcon: Icon(
                                    Icons.person_2_outlined,
                                    color: lowGray,
                                  ),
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
                                  prefixIcon: Icon(
                                    Icons.lock,
                                    color: lowGray,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      passwordVisible
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: lowGray,
                                    ),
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
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: Column(
                          // crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                        context, '/forgotPassword');
                                  },
                                  child: Text(
                                    translation(context).forgot_password,
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: primaryColor,
                                        //  fontSize: 38,
                                        fontWeight: FontWeight.w500,
                                        // letterSpacing: 0.5 ,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
                                // side: BorderSide(color: buttonColor),
                              ),
                            ),
                            onPressed:
                                isButtonEnabled ? () => _onButtonPressed() : null,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  translation(context).login,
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
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
                    ],
                  ),
          )),
    );
  }

  void _onButtonPressed() async {
    setState(() {
      _isLoading = true; // Set loading state to true when checking connection
    });
    try {
      var res = await AuthService().signInWithPassword(
        _email.text,
        _password.text,
      );
      if (res) {
        Navigator.pushReplacementNamed(
          context,
          "/bottomBar",
        );
      }
      if (_email.text.isEmpty) {
        Fluttertoast.showToast(
          msg: translation(context).enter_user_name,
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: toastRed,
          textColor: white,
          fontSize: 16.0,
        );
      }
    } on SocketException catch (e) {
      if (e.osError!.errorCode == 7) {
        Fluttertoast.showToast(
          msg: "Check your connection",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: toastRed,
          textColor: white,
          fontSize: 16.0,
        );
      }
    } finally {
      setState(() {
        _isLoading = false; // Set loading state to false after checking connection
      });
    }
  }

}
