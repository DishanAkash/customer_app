import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class Vehicle extends StatefulWidget {
  const Vehicle({super.key});

  @override
  State<Vehicle> createState() => _VehicleState();
}

class _VehicleState extends State<Vehicle> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    white,
                    lowGray.withOpacity(0.35),
                  ],
                  begin: FractionalOffset.topCenter,
                  end: FractionalOffset.bottomCenter,
                  stops: const [0.1, 1],
                  tileMode: TileMode.clamp,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).transporter_name,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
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
                            //   obscureText: passwordVisible,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).enter_transporter_name,
                              border: InputBorder.none,
                              // prefixIcon: Icon(
                              //   Icons.lock,
                              //   color: lowGray,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).vehicle_no,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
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
                            //   obscureText: passwordVisible,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).enter_vehicle_no,
                              border: InputBorder.none,
                              // prefixIcon: Icon(
                              //   Icons.lock,
                              //   color: lowGray,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).reason_for_blacklist,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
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
                            //   obscureText: passwordVisible,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).enter_reason,
                              border: InputBorder.none,
                              // prefixIcon: Icon(
                              //   Icons.lock,
                              //   color: lowGray,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          translation(context).blacklist_duration,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: black,
                              //  fontSize: 38,
                              // fontWeight: FontWeight.w700,
                              // letterSpacing: 0.5 ,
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
                            //   obscureText: passwordVisible,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: black,
                              ),
                            ),
                            //controller: _password,
                            decoration: InputDecoration(
                              contentPadding:
                              const EdgeInsets.symmetric(vertical: 8.5),
                              hintText: translation(context).enter_blacklist_duration,
                              border: InputBorder.none,
                              // prefixIcon: Icon(
                              //   Icons.lock,
                              //   color: lowGray,
                              // ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 80,
                    ),
                    child: submitButton(
                      tap: () {
                        Navigator.pushNamed(context, '/bottomBar');
                      },
                      text:
                      translation(context)
                          .done,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
