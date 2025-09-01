import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class VehicleAndDriverAction extends StatefulWidget {
  const VehicleAndDriverAction({super.key});

  @override
  State<VehicleAndDriverAction> createState() => _VehicleAndDriverActionState();
}

class _VehicleAndDriverActionState extends State<VehicleAndDriverAction> {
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
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  translation(context).v_driver_profile,
                  style: GoogleFonts.raleway(
                    textStyle: TextStyle(
                      color: black,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(top: 170, left: 20, right: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                           // Navigator.pushNamed(context, '/vehicleCreation');
                          },
                          child: Container(
                            height: 180,
                            width: 180,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                colors: [
                                  white,
                                  pink.withOpacity(0.3),
                                ],
                                begin: FractionalOffset.bottomLeft,
                                end: FractionalOffset.topRight,
                                stops: const [0.1, 1],
                                tileMode: TileMode.clamp,
                              ),
                              // image: const DecorationImage(
                              //   image: AssetImage("assets/images/truck.png"),
                              //   fit: BoxFit.fill,
                              //   opacity: 150,
                              //   //alignment: Alignment.bottomCenter
                              // ),
                              boxShadow: [
                                BoxShadow(
                                  color: lowGray.withOpacity(0.15),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: const Offset(
                                      0, 3), // changes position of shadow
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/truck.png',
                                  width: 80,
                                  height: 80,
                                ),
                                Text(
                                  translation(context).v_creation,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                        color: grey,
                                        fontSize: 14,
                                        letterSpacing: 0.5,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20,),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/driverCreation');
                          },
                          child: Container(
                            height: 180,
                            width: 180,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                colors: [
                                  white,
                                  pink.withOpacity(0.3),
                                ],
                                begin: FractionalOffset.bottomLeft,
                                end: FractionalOffset.topRight,
                                stops: const [0.1, 1],
                                tileMode: TileMode.clamp,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: lowGray.withOpacity(0.15),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: const Offset(
                                      0, 3), // changes position of shadow
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/driver.png',
                                  width: 80,
                                  height: 80,
                                ),
                                Text(
                                  translation(context).d_creation,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                        color: grey,
                                        fontSize: 14,
                                        letterSpacing: 0.5,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/profileBlackList');
                          },
                          child: Container(
                            height: 180,
                            width: 180,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                colors: [
                                  white,
                                  pink.withOpacity(0.3),
                                ],
                                begin: FractionalOffset.bottomLeft,
                                end: FractionalOffset.topRight,
                                stops: const [0.1, 1],
                                tileMode: TileMode.clamp,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: lowGray.withOpacity(0.15),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: const Offset(
                                      0, 3), // changes position of shadow
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/block.png',
                                  width: 80,
                                  height: 80,
                                ),
                                Text(
                                  translation(context).p_blacklist,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                        color: grey,
                                        fontSize: 14,
                                        letterSpacing: 0.5,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20,),
                        Container(
                          height: 180,
                          width: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: LinearGradient(
                              colors: [
                                white,
                                pink.withOpacity(0.3),
                              ],
                              begin: FractionalOffset.bottomLeft,
                              end: FractionalOffset.topRight,
                              stops: const [0.1, 1],
                              tileMode: TileMode.clamp,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: lowGray.withOpacity(0.15),
                                spreadRadius: 5,
                                blurRadius: 7,
                                offset: const Offset(
                                    0, 3), // changes position of shadow
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/brack_down.png',
                                width: 90,
                                height: 90,
                              ),
                              Text(
                                translation(context).break_down,
                                style: GoogleFonts.raleway(
                                  textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 14,
                                      letterSpacing: 0.5,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
