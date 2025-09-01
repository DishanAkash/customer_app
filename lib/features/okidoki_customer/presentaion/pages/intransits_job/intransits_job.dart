import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/core/network/api_helper.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/request/intransits_job.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/response/intransits_job_model.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/utils/button.dart';

class IntransitsJob extends StatefulWidget {
  const IntransitsJob({super.key});

  @override
  State<IntransitsJob> createState() => _IntransitsJobState();
}

class _IntransitsJobState extends State<IntransitsJob> {
  ApiHelper apiHelper = ApiHelper();
  InransitsJobResponse? inransitsJobResponse;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    try {
      setState(() {
        isLoading = true;
      });
      var response = await apiHelper.post(
          "/CustomerAppApiController/fetchIntransitShipmentsData",
          IntransitsShipmentRequest(
            customerId: AppConstants.customerId.toString(),
            shippingPointId: AppConstants.shippingPointId.toString(),
          ));
      inransitsJobResponse =
          InransitsJobResponse.fromJson(json.decode(response as String));
      print(inransitsJobResponse?.shipmentData.length);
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
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[white, appbarGradient])),
          ),
          title: Text(
            translation(context).intransits_job,
            style: GoogleFonts.raleway(
              textStyle: TextStyle(
                  color: black,
                  fontSize: 18,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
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
                //top: 160,
                bottom: 20,
              ),
              child: Center(
                child: isLoading
                    ? CircularProgressIndicator(
                        color: loadingRed,
                      )
                    : ListView.builder(
                        itemCount: inransitsJobResponse?.shipmentData.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 10),
                                      child: Align(
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: [
                                            Text(
                                              inransitsJobResponse!
                                                  .shipmentData[index].shipmentNo
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                  color: black),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  inransitsJobResponse!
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
                                                  inransitsJobResponse!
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
                                            inransitsJobResponse!
                                                .shipmentData[index].customerName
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
                                            inransitsJobResponse!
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
                                                child:
                                                    Container(color: Colors.grey),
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
                                                inransitsJobResponse!
                                                    .shipmentData[index]
                                                    .pickupLocationName
                                                    .toString(),
                                                style: GoogleFonts.raleway(
                                                  textStyle: TextStyle(
                                                    color: black,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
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
                                                    inransitsJobResponse!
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
                                                inransitsJobResponse!
                                                    .shipmentData[index]
                                                    .deliveryLocationName
                                                    .toString(),
                                                style: GoogleFonts.raleway(
                                                  textStyle: TextStyle(
                                                    color: black,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.bold,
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
                                                    inransitsJobResponse!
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
                                            inransitsJobResponse!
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
                                                width: 100,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: lowGray),
                                                child: Center(
                                                  child: Text(
                                                    'PENDING',
                                                    style: GoogleFonts.raleway(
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
                                          SizedBox(
                                            child: SizedBox(
                                              width: 120,
                                              child: OutlinedButton(
                                                onPressed: () {
                                                  showModalBottomSheet(
                                                    showDragHandle: true,
                                                    backgroundColor: white,
                                                    context: context,
                                                    builder:
                                                        (BuildContext context) {
                                                      return SizedBox(
                                                        height: 250,
                                                        //width: width,
                                                        child: Column(
                                                          //  mainAxisAlignment: MainAxisAlignment.center,
                                                          children: [
                                                            Image.asset(
                                                              'assets/images/Budu_Ammo.png',
                                                              //alignment: Alignment,
                                                              width: 80,
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Text(
                                                              translation(context)
                                                                  .shipment_approved,
                                                              style: TextStyle(
                                                                  // fontWeight: FontWeight.bold,
                                                                  fontSize: 15,
                                                                  color: black,
                                                                  fontFamily:
                                                                      'HelveticaNeueBD'),
                                                            ),
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Text(
                                                              translation(context)
                                                                  .do_you_want_to_approve_this_shipment,
                                                              style: TextStyle(
                                                                  // fontWeight: FontWeight.bold,
                                                                  fontSize: 15,
                                                                  color: black,
                                                                  fontFamily:
                                                                      'HelveticaNeue Light'),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                left: 35,
                                                                right: 35,
                                                                top: 20,
                                                              ),
                                                              child: submitButton(
                                                                tap: () {
                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                                text: translation(
                                                                        context)
                                                                    .approve,
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                style: OutlinedButton.styleFrom(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(18),
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.thumb_up,
                                                      size: 10,
                                                      color: grey,
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Text(
                                                      'Approve',
                                                      style: GoogleFonts.raleway(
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
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
