import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/core/network/api_helper.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/request/pending_jobs.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/request/shipment_details.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/response/pending_job_model.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/response/shipment_details.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ApiHelper apiHelper = ApiHelper();
  PendingJobResponse? pendingjobresponse;
  ShipmentDetailsResponse? shipmentDetailsResponse;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getData();
    // getJobDetails();
  }

  void getData() async {
    try {
      setState(() {
        isLoading = true;
      });
      var response = await apiHelper.post(
          "/CustomerAppApiController/fetchPendingShipmentsData",
          PendingShipmentRequest(
            customerId: AppConstants.customerId.toString(),
            shippingPointId: AppConstants.shippingPointId.toString(),
          ));
      pendingjobresponse =
          PendingJobResponse.fromJson(json.decode(response as String));
      print(pendingjobresponse?.shipmentData.length);
    } on ServerException catch (e) {
      Fluttertoast.showToast(
        msg: e.errorResponseModel.message ?? "something went wrong",
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: toastRed,
        textColor: white,
        fontSize: 16.0,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void getJobDetails() async {
    try {
      setState(() {
        isLoading = true;
      });
      var response = await apiHelper.post(
          "/CustomerAppApiController/fetchShipmentSummary",
          ShipmentDetailsRequest(
            customerId: AppConstants.customerId.toString(),
            shippingPointId: AppConstants.shippingPointId.toString(),
            shipmentId:
                pendingjobresponse!.shipmentData[0].shipmentId.toString(),
          ));
      shipmentDetailsResponse =
          ShipmentDetailsResponse.fromJson(json.decode(response as String));
      print(shipmentDetailsResponse?.shipmentData.length);
    } on ServerException catch (e) {
      Fluttertoast.showToast(
        msg: e.errorResponseModel.message ?? "something went wrong",
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: toastRed,
        textColor: white,
        fontSize: 16.0,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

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
                  top: 160,
                  bottom: 20,
                ),
                child: Center(
                  child: isLoading
                      ? CircularProgressIndicator(
                          color: loadingRed,
                        )
                      : ListView.builder(
                          itemCount: pendingjobresponse?.shipmentData.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                getJobDetails();
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  showDragHandle: true,
                                  backgroundColor: white,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return SizedBox(
                                      height: height / 1.5,
                                      child: SingleChildScrollView(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              right: 20, bottom: 20),
                                          child: Column(
                                            children: [
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: GestureDetector(
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Icon(
                                                    Icons.highlight_off,
                                                    size: 20,
                                                    color: lightRed,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                translation(context)
                                                    .shipment_details,
                                                style: GoogleFonts.raleway(
                                                  textStyle: TextStyle(
                                                    color: black,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    // letterSpacing: 0.5,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              Text(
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
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 20),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .shipment_no,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "S2023-0002",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .shipment_date,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "2023-11-16",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .shipment_no,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "S2023-0002",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .customer,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              // fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "PT EFL GLOBAL INDONESIA",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .shipping_point,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              // fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "IMPORT SEA FREIGHT",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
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
                                              Text(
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
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 20),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .v_type,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "TRAILER 20",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .v_no,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "B 9967 KXS",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .driver_details,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "BARBAR|08231293772",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .attended_by_at,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              // fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "TANIA VALERY @ 2023-11-17 20:11:43",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .b_type,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "IMPORT",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .shipper_name,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "AIRINDTRG|PT.AIRFAST INDONESIA",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .cargo_type,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "MACHINERY",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .sales_person_name,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "NABILA ARIE",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .total_cbm,
                                                              //shipment cbm
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "20.000",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .total_weight,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "0.000",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                              Text(
                                                translation(context)
                                                    .location_details,
                                                style: GoogleFonts.raleway(
                                                  textStyle: TextStyle(
                                                    color: lowGray,
                                                    fontSize: 12,
                                                    // letterSpacing: 0.5,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 20),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .pick_lo,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              //  fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "CL30|TANJUNG PRIOK PORT",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .pick_in,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "2023:11:19 19:00",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .pick_out,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "2023-11-19 21:00",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .delivery_lo,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              // fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "PT ENKEI INDONESIA - CIKARANG",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .delivery_in,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  //  fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "2023-11-19 20:00",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              translation(
                                                                      context)
                                                                  .delivery_out,
                                                              style: GoogleFonts
                                                                  .raleway(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: grey,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  // fontWeight: FontWeight.bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              "2023-11-16 22:00",
                                                              style: GoogleFonts
                                                                  .roboto(
                                                                textStyle:
                                                                    TextStyle(
                                                                  color: black,
                                                                  fontSize: 12,
                                                                  // letterSpacing: 0.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          translation(context)
                                                              .remarks,
                                                          style: GoogleFonts
                                                              .raleway(
                                                            textStyle:
                                                                TextStyle(
                                                              color: grey,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              // fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          "OPS AGUNG TAMAL",
                                                          style: GoogleFonts
                                                              .roboto(
                                                            textStyle:
                                                                TextStyle(
                                                              color: black,
                                                              fontSize: 12,
                                                              // letterSpacing: 0.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: height / 2.1,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: white,
                                    // image: const DecorationImage(
                                    //   image: AssetImage("assets/card_bg.png"),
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
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: Align(
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                Text(
                                                  pendingjobresponse!
                                                      .shipmentData[index]
                                                      .shipmentNo
                                                      .toString(),
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 20,
                                                      color: black),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      pendingjobresponse!
                                                          .shipmentData[index]
                                                          .shipmentCreatedBy
                                                          .toString(),
                                                      style: TextStyle(
                                                          //  fontWeight: FontWeight.bold,
                                                          fontSize: 12,
                                                          color: grey),
                                                    ),
                                                    Text(
                                                      " @",
                                                      style: TextStyle(
                                                          //  fontWeight: FontWeight.bold,
                                                          fontSize: 12,
                                                          color: grey),
                                                    ),
                                                    Text(
                                                      pendingjobresponse!
                                                          .shipmentData[index]
                                                          .shipmentCreatedAt
                                                          .toString(),
                                                      style: TextStyle(
                                                          //  fontWeight: FontWeight.bold,
                                                          fontSize: 12,
                                                          color: grey),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 20, top: 22),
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
                                                pendingjobresponse!
                                                    .shipmentData[index]
                                                    .customerName
                                                    .toString(),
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
                                          padding:
                                              const EdgeInsets.only(left: 20),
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
                                                pendingjobresponse!
                                                    .shipmentData[index]
                                                    .shippingPointName
                                                    .toString(),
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                                    child: Container(
                                                        color: Colors.grey),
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
                                                    pendingjobresponse!
                                                        .shipmentData[index]
                                                        .pickupLocationName
                                                        .toString(),
                                                    style: GoogleFonts.raleway(
                                                      textStyle: TextStyle(
                                                        color: black,
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "@",
                                                        style: TextStyle(
                                                            //  fontWeight: FontWeight.bold,
                                                            fontSize: 12,
                                                            color: grey),
                                                      ),
                                                      Text(
                                                        pendingjobresponse!
                                                            .shipmentData[index]
                                                            .pickupArrivalDatetime
                                                            .toString(),
                                                        style: TextStyle(
                                                          color: grey,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(
                                                    height: 15,
                                                  ),
                                                  Text(
                                                    pendingjobresponse!
                                                        .shipmentData[index]
                                                        .deliveryLocationName
                                                        .toString(),
                                                    style: GoogleFonts.raleway(
                                                      textStyle: TextStyle(
                                                        color: black,
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        "@",
                                                        style: TextStyle(
                                                            //  fontWeight: FontWeight.bold,
                                                            fontSize: 12,
                                                            color: grey),
                                                      ),
                                                      Text(
                                                        pendingjobresponse!
                                                            .shipmentData[index]
                                                            .deliveryDepartureDatetime
                                                            .toString(),
                                                        style: TextStyle(
                                                          color: grey,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 20, top: 12),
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
                                                pendingjobresponse!
                                                    .shipmentData[index]
                                                    .vehicleTypeName
                                                    .toString(),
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
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 24, top: 22, right: 20),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 4,
                                                    backgroundColor: grey,
                                                  ),
                                                  const SizedBox(
                                                    width: 10,
                                                  ),
                                                  Container(
                                                    height: 30,
                                                    width: 100,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        color: lowGray
                                                            .withOpacity(0.6)),
                                                    child: Center(
                                                      child: Text(
                                                        'PENDING',
                                                        style:
                                                            GoogleFonts.raleway(
                                                          textStyle: TextStyle(
                                                            color: black,
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            // letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // SizedBox(
                                              //   width: 120,
                                              //   child: OutlinedButton(
                                              //     onPressed: () {
                                              //       showModalBottomSheet(
                                              //         showDragHandle: true,
                                              //         backgroundColor: white,
                                              //         context: context,
                                              //         builder: (BuildContext context) {
                                              //           return SizedBox(
                                              //             height: 250,
                                              //             //width: width,
                                              //             child: Column(
                                              //               //  mainAxisAlignment: MainAxisAlignment.center,
                                              //               children: [
                                              //                 Image.asset(
                                              //                   'assets/images/Budu_Ammo.png',
                                              //                   //alignment: Alignment,
                                              //                   width: 80,
                                              //                 ),
                                              //                 const SizedBox(
                                              //                   height: 10,
                                              //                 ),
                                              //                 Text(
                                              //                   translation(context)
                                              //                       .shipment_approved,
                                              //                   style: TextStyle(
                                              //                       // fontWeight: FontWeight.bold,
                                              //                       fontSize: 15,
                                              //                       color: black,
                                              //                       fontFamily:
                                              //                           'HelveticaNeueBD'),
                                              //                 ),
                                              //                 const SizedBox(
                                              //                   height: 10,
                                              //                 ),
                                              //                 Text(
                                              //                   translation(context)
                                              //                       .do_you_want_to_approve_this_shipment,
                                              //                   style: TextStyle(
                                              //                       // fontWeight: FontWeight.bold,
                                              //                       fontSize: 15,
                                              //                       color: black,
                                              //                       fontFamily:
                                              //                           'HelveticaNeue Light'),
                                              //                 ),
                                              //                 Padding(
                                              //                   padding:
                                              //                       const EdgeInsets.only(
                                              //                     left: 35,
                                              //                     right: 35,
                                              //                     top: 20,
                                              //                   ),
                                              //                   child: submitButton(
                                              //                     tap: () {
                                              //                       Navigator.pop(
                                              //                           context);
                                              //                     },
                                              //                     text:
                                              //                         translation(context)
                                              //                             .approve,
                                              //                   ),
                                              //                 ),
                                              //               ],
                                              //             ),
                                              //           );
                                              //         },
                                              //       );
                                              //     },
                                              //     style: OutlinedButton.styleFrom(
                                              //       shape: RoundedRectangleBorder(
                                              //         borderRadius:
                                              //             BorderRadius.circular(18),
                                              //       ),
                                              //     ),
                                              //     child: Row(
                                              //       children: [
                                              //         Icon(
                                              //           Icons.thumb_up,
                                              //           size: 10,
                                              //           color: grey,
                                              //         ),
                                              //         const SizedBox(
                                              //           width: 10,
                                              //         ),
                                              //         Text(
                                              //           'Approve',
                                              //           style: GoogleFonts.raleway(
                                              //             textStyle: TextStyle(
                                              //               color: grey,
                                              //               fontSize: 12,
                                              //               fontWeight: FontWeight.bold,
                                              //               // letterSpacing: 0.5,
                                              //             ),
                                              //           ),
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                              // )
                                              SizedBox(
                                                width: 120,
                                                child: OutlinedButton(
                                                  onPressed: () {
                                                    showModalBottomSheet(
                                                      isScrollControlled: true,
                                                      showDragHandle: true,
                                                      backgroundColor: white,
                                                      context: context,
                                                      builder: (BuildContext
                                                          context) {
                                                        return SizedBox(
                                                          height: height * 0.75,
                                                          child: Stack(
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left:
                                                                            20,
                                                                        right:
                                                                            20),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text(
                                                                      'Assign Vehicle',
                                                                      style: GoogleFonts
                                                                          .raleway(
                                                                        textStyle:
                                                                            TextStyle(
                                                                          color:
                                                                              black,
                                                                          fontSize:
                                                                              15,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          // letterSpacing: 0.5,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    GestureDetector(
                                                                      onTap:
                                                                          () {
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .highlight_off,
                                                                        size:
                                                                            20,
                                                                        color:
                                                                            lightRed,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        top: 30,
                                                                        left:
                                                                            20),
                                                                child: Row(
                                                                  children: [
                                                                    Text(
                                                                      translation(
                                                                              context)
                                                                          .shipment_no,
                                                                      style: GoogleFonts
                                                                          .raleway(
                                                                        textStyle:
                                                                            TextStyle(
                                                                          color:
                                                                              grey,
                                                                          fontSize:
                                                                              12,
                                                                          // fontWeight: FontWeight.bold,
                                                                          // letterSpacing: 0.5,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Text(
                                                                      '208214897',
                                                                      style: GoogleFonts
                                                                          .roboto(
                                                                        textStyle:
                                                                            TextStyle(
                                                                          color:
                                                                              grey,
                                                                          fontSize:
                                                                              12,
                                                                          // fontWeight: FontWeight.bold,
                                                                          // letterSpacing: 0.5,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        top: 60,
                                                                        left:
                                                                            20,
                                                                        right:
                                                                            20),
                                                                child: SizedBox(
                                                                  height: 40,
                                                                  child:
                                                                      SearchBar(
                                                                    trailing: [
                                                                      IconButton(
                                                                        icon: const Icon(
                                                                            Icons.search),
                                                                        onPressed:
                                                                            () {
                                                                          // print('Use image search');
                                                                        },
                                                                      ),
                                                                    ],
                                                                    // other arguments
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding: const EdgeInsets
                                                                    .only(
                                                                    top: 120,
                                                                    right: 20,
                                                                    bottom: 20,
                                                                    left: 20),
                                                                child: ListView
                                                                    .builder(
                                                                  itemCount: 10,
                                                                  shrinkWrap:
                                                                      true,
                                                                  itemBuilder:
                                                                      (context,
                                                                          index) {
                                                                    return Padding(
                                                                      padding: const EdgeInsets
                                                                          .all(
                                                                          8.0),
                                                                      child:
                                                                          Container(
                                                                        height:
                                                                            height /
                                                                                3,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          border:
                                                                              Border.all(color: Colors.blueAccent),
                                                                          borderRadius:
                                                                              BorderRadius.circular(15),
                                                                          color:
                                                                              white,
                                                                        ),
                                                                        child:
                                                                            SingleChildScrollView(
                                                                          child:
                                                                              Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            children: [
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(top: 10, left: 20),
                                                                                child: Align(
                                                                                  alignment: Alignment.topLeft,
                                                                                  child: Text(
                                                                                    'B 9444 CRV',
                                                                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: darkBlue),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(left: 20, top: 22, right: 20),
                                                                                child: Container(
                                                                                  height: 40,
                                                                                  width: width,
                                                                                  decoration: BoxDecoration(
                                                                                    border: Border.all(color: Colors.blueAccent),
                                                                                    borderRadius: BorderRadius.circular(5),
                                                                                    color: white,
                                                                                  ),
                                                                                  child: Padding(
                                                                                    padding: const EdgeInsets.all(8.0),
                                                                                    child: Align(
                                                                                      alignment: Alignment.centerLeft,
                                                                                      child: Text(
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
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
                                                                                child: Container(
                                                                                  height: 50,
                                                                                  width: width,
                                                                                  decoration: BoxDecoration(
                                                                                    border: Border.all(color: Colors.blueAccent),
                                                                                    borderRadius: BorderRadius.circular(5),
                                                                                    color: white,
                                                                                  ),
                                                                                  child: DropdownSearch<String>(
                                                                                    popupProps: const PopupProps.menu(showSelectedItems: true, showSearchBox: true),
                                                                                    items: const [
                                                                                      "Brazil",
                                                                                      "Italia ",
                                                                                      "Tunisia",
                                                                                      'Canada'
                                                                                    ],
                                                                                    dropdownDecoratorProps: const DropDownDecoratorProps(
                                                                                      dropdownSearchDecoration: InputDecoration(
                                                                                        hintText: "Select Driver",
                                                                                        border: InputBorder.none,
                                                                                      ),
                                                                                    ),
                                                                                    onChanged: print,
                                                                                    // selectedItem:
                                                                                    //     "Brazil",
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(
                                                                                  left: 20,
                                                                                  right: 20,
                                                                                  top: 20,
                                                                                ),
                                                                                child: submitButton(
                                                                                  tap: () {
                                                                                    Navigator.pop(context);
                                                                                  },
                                                                                  text: translation(context).attended,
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
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                  style:
                                                      OutlinedButton.styleFrom(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              18),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.check_box,
                                                        size: 10,
                                                        color: grey,
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      Text(
                                                        'Attend',
                                                        style:
                                                            GoogleFonts.raleway(
                                                          textStyle: TextStyle(
                                                            color: grey,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            // letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                )),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  translation(context).today_job,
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
                padding: const EdgeInsets.only(top: 40, left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: (height / 10) + 20,
                        width: width / 5,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Column(
                              children: [
                                const SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  width: width / 5,
                                  height: height / 10,
                                  decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: lowGray,
                                        blurRadius: 3,
                                        offset: const Offset(
                                            0, 1), // Shadow position
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        isLoading
                                            ? const Text('-')
                                            : Text(
                                                pendingjobresponse!
                                                    .shipmentData[0]
                                                    .pendingCount
                                                    .pendingCount
                                                    .toString(),
                                                style: GoogleFonts.raleway(
                                                  textStyle: TextStyle(
                                                    color: darkBlue,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w700,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                              ),
                                        Text(
                                          translation(context).pending,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              color: lowGray,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                width: width / 10,
                                height: height / 18,
                                //  color: Colors.red,
                                decoration: BoxDecoration(
                                  color: lowGray,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.thumbs_up_down,
                                    size: 24,
                                    color: lightRed,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/attended');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 5,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 5,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          isLoading
                                              ? const Text('-')
                                              : Text(
                                                  pendingjobresponse!
                                                      .shipmentData[0]
                                                      .attendedCount
                                                      .attendedCount
                                                      .toString(),
                                                  style: GoogleFonts.raleway(
                                                    textStyle: TextStyle(
                                                      color: darkBlue,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                ),
                                          Text(
                                            translation(context).attended,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                // letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.offline_pin,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/intransitsJob');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 4,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 4,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          isLoading
                                              ? const Text('-')
                                              : Text(
                                                  pendingjobresponse!
                                                      .shipmentData[0]
                                                      .intransitCount
                                                      .intransitCount
                                                      .toString(),
                                                  style: GoogleFonts.raleway(
                                                    textStyle: TextStyle(
                                                      color: darkBlue,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                ),
                                          Text(
                                            translation(context).intransits,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                //  letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.local_shipping,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/completeJob');
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: (height / 10) + 20,
                          width: width / 5,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    width: width / 5,
                                    height: height / 10,
                                    decoration: BoxDecoration(
                                      color: white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: lowGray,
                                          blurRadius: 3,
                                          offset: const Offset(
                                              0, 1), // Shadow position
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          isLoading
                                              ? const Text('-')
                                              : Text(
                                                  pendingjobresponse!
                                                      .shipmentData[0]
                                                      .completedCount
                                                      .completedCount
                                                      .toString(),
                                                  style: GoogleFonts.raleway(
                                                    textStyle: TextStyle(
                                                      color: darkBlue,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                ),
                                          Text(
                                            translation(context).completed,
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                color: lowGray,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                // letterSpacing: 0.5,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.topCenter,
                                child: Container(
                                  width: width / 10,
                                  height: height / 18,
                                  //  color: Colors.red,
                                  decoration: BoxDecoration(
                                    color: lowGray,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.check_circle,
                                      size: 24,
                                      color: lightRed,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: floatingButtonColor,
          onPressed: () {
            Navigator.pushNamed(context, '/createShipmentFirst');
          },
          icon: Icon(
            Icons.edit,
            color: pink,
          ),
          label: Text(
            translation(context).new_shipment,
            style: GoogleFonts.raleway(
              textStyle: TextStyle(
                color: pink,
                fontSize: 13,
                // letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
