import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class SaveShipment extends StatefulWidget {
  const SaveShipment({super.key});

  @override
  State<SaveShipment> createState() => _SaveShipmentState();
}

class _SaveShipmentState extends State<SaveShipment> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return  SafeArea(
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[white, appbarGradient])),
          ),
          title: Text(
            translation(context).create_shipment,
            style: GoogleFonts.raleway(
              textStyle: TextStyle(
                  color: black,
                  fontSize: 18,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: SizedBox(
          
            //height: height / 1.5,
            child: Padding(
              padding:
              const EdgeInsets.only( bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      translation(context).shipment_details,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          // letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      translation(context)
                          .booking_information,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: lowGray,
                          fontSize: 12,
                          // letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .shipment_no,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "S2023-0002",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .shipment_date,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "2023-11-16",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .shipment_no,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "S2023-0002",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).customer,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "PT EFL GLOBAL INDONESIA",
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context)
                                  .shipping_point,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "IMPORT SEA FREIGHT",
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      translation(context).v_con_info,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: lowGray,
                          fontSize: 12,
                          // letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .v_type,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "TRAILER 20",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .b_type,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "IMPORT",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .shipper_name,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "AIRINDTRG|PT.AIRFAST INDONESIA",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .cargo_type,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "MACHINERY",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 26,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .sales_person_name,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "NABILA ARIE",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .total_cbm,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "20.000",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 37,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .total_weight,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "0.000",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      translation(context).location_details,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: lowGray,
                          fontSize: 12,
                          // letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).pick_lo,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  //  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "CL30|TANJUNG PRIOK PORT",
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .pick_in,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "2023:11:19 19:00",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .pick_out,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "2023-11-19 21:00",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context)
                                  .delivery_lo,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "PT ENKEI INDONESIA - CIKARANG",
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .delivery_in,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      //  fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "2023-11-19 20:00",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  translation(context)
                                      .delivery_out,
                                  style:
                                  GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: grey,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      // fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "2023-11-16 22:00",
                                  style: GoogleFonts.roboto(
                                    textStyle: TextStyle(
                                      color: black,
                                      fontSize: 12,
                                      // letterSpacing: 0.5,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      translation(context).via_location,
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: lowGray,
                          fontSize: 12,
                          // letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              translation(context).pick_lo,
                              style: GoogleFonts.raleway(
                                textStyle: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  //  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "CL30|TANJUNG PRIOK PORT",
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  color: black,
                                  fontSize: 12,
                                  // letterSpacing: 0.5,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
          
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 30,
                      right: 20,
                      top: 20,
                    ),
                    child: submitButton(
                      tap: () {
                        Navigator.pushNamed(context, '/bottomBar');
                      },
                      text: translation(context).create,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
