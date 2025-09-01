// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:okidoki_customer/features/okidoki_customer/data/model/job_models/pending_job_model.dart';
// import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
// import 'package:okidoki_customer/features/okidoki_customer/domain/constant.dart';
// import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';
//
// class ShipmentServices {
//   Future<PendingJobResponse?> pendingShipment() async {
//     final Map<String, String> headers = {
//       HttpHeaders.authorizationHeader: "Bearer ${AppConstants.getToken}",
//       HttpHeaders.contentTypeHeader: "application/json",
//     };
//     try {
//       Uri uri = Uri(
//         scheme: urlScheme,
//         host: baseUrl,
//         path: "$basePath/fetchPendingShipmentsData",
//       );
//       var body = jsonEncode({
//         'customer_id': AppConstants.customerId,
//         'shipping_point_id': AppConstants.shippingPointId,
//       });
//
//       final http.Response str =
//           await http.post(uri, headers: headers, body: body);
//       if (str.statusCode == 200) {
//         final jsonData = json.decode(str.body);
//         // PendingJobResponse pendingJobResponse = PendingJobResponse.fromJson(jsonData);
//         // List<ShipmentDatum> shipmentData = pendingJobResponse.shipmentData;
//         // List<ShipmentDatum> jobList = [];
//         // jobList = shipmentData;
//         // print(jobList[0].shipmentNo);
//       } else if (str.statusCode == 401) {
//         const CircularProgressIndicator();
//         Fluttertoast.showToast(
//           msg: "Failed to load the job list",
//           toastLength: Toast.LENGTH_SHORT,
//           timeInSecForIosWeb: 1,
//           backgroundColor: toastRed,
//           textColor: white,
//           fontSize: 16.0,
//         );
//       } else {}
//     } on TimeoutException catch (e) {
//       const CircularProgressIndicator();
//       Fluttertoast.showToast(
//         msg: "Request timeout.",
//         toastLength: Toast.LENGTH_SHORT,
//         timeInSecForIosWeb: 1,
//         backgroundColor: toastRed,
//         textColor: white,
//         fontSize: 16.0,
//       );
//     } on SocketException catch (e) {
//       const CircularProgressIndicator();
//       if (e.osError!.errorCode == 7) {
//         Fluttertoast.showToast(
//           msg: "Check your connection",
//           toastLength: Toast.LENGTH_SHORT,
//           timeInSecForIosWeb: 1,
//           backgroundColor: toastRed,
//           textColor: white,
//           fontSize: 16.0,
//         );
//       } else {}
//     } catch (e) {
//     }
//     return null;
//   }
// }
