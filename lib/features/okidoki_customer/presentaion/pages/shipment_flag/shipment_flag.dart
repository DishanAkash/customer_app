import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class ShipmentFlag extends StatefulWidget {
  const ShipmentFlag({super.key});

  @override
  State<ShipmentFlag> createState() => _ShipmentFlagState();
}

class _ShipmentFlagState extends State<ShipmentFlag> {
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
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 40,
                bottom: 20,
              ),
              child: ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: height / 1.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: white,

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
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Align(
                                alignment: Alignment.center,
                                child: Column(
                                  children: [
                                    Text(
                                      'S2022-0001',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                          color: black),
                                    ),
                                    Text(
                                      'NINDA NURUL @ 2023-11-13 16:48:24',
                                      style: TextStyle(
                                        //  fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: grey),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(left: 20, top: 22),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.account_balance,
                                    size: 20,
                                    color: grey,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    'PT EFL GLOBAL INDONESIA',
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: grey,
                                        //fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        // letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.store,
                                    size: 20,
                                    color: grey,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    'PT EFL GLOBAL INDONESIA',
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: grey,
                                        //fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        // letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 28, top: 25),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        radius: 4,
                                        backgroundColor: black,
                                      ),
                                      SizedBox(
                                        height: height / 20.5,
                                        width: 2,
                                        child: Container(color: Colors.grey),
                                      ),
                                      CircleAvatar(
                                        radius: 4,
                                        backgroundColor: lightRed,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Tanjung Emas port',
                                        style: GoogleFonts.raleway(
                                          textStyle: TextStyle(
                                            color: black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '@ 2023-01-01 10.00',
                                        style: TextStyle(
                                          color: grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      Text(
                                        'PT Port Indonesia Sejahtera - Karanganyar',
                                        style: GoogleFonts.raleway(
                                          textStyle: TextStyle(
                                            color: black,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '@ 2023-01-01 3.00',
                                        style: TextStyle(
                                          color: grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(left: 20, top: 12),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.local_shipping,
                                    size: 20,
                                    color: grey,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    'TRAILER 40',
                                    style: GoogleFonts.raleway(
                                      textStyle: TextStyle(
                                        color: grey,
                                        //fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        // letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '| B 9276 TZ',
                                    style: GoogleFonts.roboto(
                                      textStyle: TextStyle(
                                        color: grey,
                                        //fontSize: 18,
                                       // fontWeight: FontWeight.w500,
                                        // letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(top: 15),
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  translation(context).flag_information,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      //fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      // letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20,top: 12,right: 20),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          translation(context).flag_type,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: grey,
                                              fontSize: 15,
                                             // fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Late',
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          translation(context).flag_type,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: grey,
                                              fontSize: 15,
                                              // fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Late',
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          translation(context).flag_type,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: grey,
                                              fontSize: 15,
                                              // fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          'Late',
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: black,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                              child: Container(
                                height: height / 8,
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
                                  maxLines: 8,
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
                                    hintText: translation(context).reason,
                                    border: InputBorder.none,
                                    // prefixIcon: Icon(
                                    //   Icons.lock,
                                    //   color: lowGray,
                                    // ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.only(
                                left: 20,
                                right: 20,
                                top: 10,
                              ),
                              child: submitButton(
                                tap: () {
                                  //Navigator.pushNamed(context, '/createShipmentThird');
                                },
                                text:
                                translation(context)
                                    .resolve,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  translation(context).shipment_flag,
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
          ],
        ),
      ),
    );
  }
}