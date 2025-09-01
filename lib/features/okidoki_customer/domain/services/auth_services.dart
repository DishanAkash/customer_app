import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:okidoki_customer/features/okidoki_customer/data/model/login_model.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/domain/constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/presentaion/styles/colors.dart';

class AuthService {
  Future<bool> signInWithPassword(
    username,
    password,
  ) async {
    final Map<String, String> headers = {
      HttpHeaders.contentTypeHeader: "application/json",
    };
    try {
      Uri uri = Uri(
        scheme: urlScheme,
        host: baseUrl,
        path: "$basePathLogin/loginApp",
      );
      var body = jsonEncode({
        'user_name': username,
        'password': password,
      });

      final http.Response str =
          await http.post(uri, headers: headers, body: body);
      if (str.statusCode == 200) {
        const CircularProgressIndicator();
        var data = jsonDecode(str.body);
        LoggingResponse loggingResponse = LoggingResponse.fromJson(data);
        AppConstants.getToken = loggingResponse.token ?? '';
        AppConstants.customerId = loggingResponse.userData.customerId ?? '';
        AppConstants.shippingPointId =
            loggingResponse.userData.shippingPointId ?? '';
        Fluttertoast.showToast(
          msg: "Logging SuccessFully!!",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: grey,
          textColor: white,
          fontSize: 16.0,
        );
        return true;
      } else if (str.statusCode == 401) {
        const CircularProgressIndicator();
        Fluttertoast.showToast(
          msg: "Invalid Login Credentials",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: toastRed,
          textColor: white,
          fontSize: 16.0,
        );
        return false;
      } else {
        print("aaaaa");
        return false;
      }
    } on TimeoutException catch (e) {
      const CircularProgressIndicator();
      Fluttertoast.showToast(
        msg: "Request timeout.",
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: toastRed,
        textColor: white,
        fontSize: 16.0,
      );
      return false;
    } on SocketException catch (e) {
      const CircularProgressIndicator();
      if (e.osError!.errorCode == 7) {
        Fluttertoast.showToast(
          msg: "Check your connection",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: toastRed,
          textColor: white,
          fontSize: 16.0,
        );
      } else {}
      return false;
    } catch (e) {
      return false;
    }
  }
}
