import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:okidoki_customer/core/network/api_helper.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/classes/language_constants.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/request/attended_job.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/model/response/attended_job_model.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class AttendedJobs extends StatefulWidget {
  const AttendedJobs({super.key});

  @override
  State<AttendedJobs> createState() => _AttendedJobsState();
}

class _AttendedJobsState extends State<AttendedJobs> {
  ApiHelper apiHelper = ApiHelper();
  AttendedJobResponse? attendedJobResponse;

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
          "/CustomerAppApiController/fetchAttendedShipmentsData",
          AttendedShipmentRequest(
            customerId: AppConstants.customerId.toString(),
            shippingPointId: AppConstants.shippingPointId.toString(),
          ));
      attendedJobResponse =
          AttendedJobResponse.fromJson(json.decode(response as String));
      print(attendedJobResponse?.shipmentData.length);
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
            translation(context).attended_job,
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
                        itemCount: attendedJobResponse?.shipmentData.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: height / 2.1,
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
                                              attendedJobResponse!
                                                  .shipmentData[index]
                                                  .shipmentNo
                                                  .toString(),
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                  color: black),
                                            ),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  attendedJobResponse!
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
                                                  attendedJobResponse!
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
                                            attendedJobResponse!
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
                                            attendedJobResponse!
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
                                                attendedJobResponse!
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
                                                    attendedJobResponse!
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
                                                attendedJobResponse!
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
                                                    attendedJobResponse!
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
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pushNamed(
                                            context, '/vehicleProfile');
                                      },
                                      child: Padding(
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
                                              attendedJobResponse!
                                                  .shipmentData[index]
                                                  .vehicleTypeName
                                                  .toString(),
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: blue,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              " | ",
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: blue,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              attendedJobResponse!
                                                  .shipmentData[index]
                                                  .vehicleNo
                                                  .toString(),
                                              style: GoogleFonts.roboto(
                                                textStyle: TextStyle(
                                                  color: blue,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pushNamed(
                                            context, '/driverProfile');
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 20, top: 12),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.account_circle_rounded,
                                              size: 20,
                                              color: grey,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              attendedJobResponse!
                                                  .shipmentData[index]
                                                  .driverName
                                                  .toString(),
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
                                                  color: blue,
                                                  //fontSize: 18,
                                                  fontWeight: FontWeight.w500,
                                                  // letterSpacing: 0.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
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
                                                backgroundColor: blue,
                                              ),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                width: 100,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(5),
                                                    color: blue.withOpacity(0.1)),
                                                child: Center(
                                                  child: Text(
                                                    'PENDING',
                                                    style: GoogleFonts.raleway(
                                                      textStyle: TextStyle(
                                                        color: blue,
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
                                          GestureDetector(
                                            onTap: () {},
                                            child: Image.asset(
                                              'assets/images/location.png',
                                              //alignment: Alignment,
                                              width: 30,
                                            ),
                                          ),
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
