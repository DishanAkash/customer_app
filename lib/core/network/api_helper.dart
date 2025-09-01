import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:okidoki_customer/core/network/error_response_model.dart';
import 'package:okidoki_customer/features/okidoki_customer/data/utils/app_constant.dart';
import 'package:okidoki_customer/features/okidoki_customer/domain/constant.dart';

class ApiHelper {
  Future<dynamic> post(String endPoint, dynamic body) async {
    final Map<String, String> headers = {
      HttpHeaders.authorizationHeader: "Bearer ${AppConstants.getToken}",
      HttpHeaders.contentTypeHeader: "application/json",
    };
    try {
      Uri uri = Uri(
        scheme: urlScheme,
        host: baseUrl,
        path: endPoint,
      );
      print(body);
      final http.Response response =
          await http.post(uri, headers: headers, body: jsonEncode(body));
      if (response.body != null) {
        print(response.body);
        final jsonData = json.decode(response.body);
        if (response.statusCode == 200) {
          if( jsonData["status"]==200){
            return response.body;
          }else{
            throw ServerException(
              ErrorResponseModel.fromJson(jsonData),
            );
          }

        } else if (response.statusCode < 200 || response.statusCode > 400) {
          throw ServerException(
            ErrorResponseModel.fromJson(jsonData),
          );
        } else {
          throw ServerException(
            ErrorResponseModel(
                errorCode: response.statusCode, message: "No Shipment"),
          );
        }
      }
    } on TimeoutException catch (e) {
      throw ServerException(ErrorResponseModel(message: "Request timeout."));
    } on SocketException catch (e) {
      if (e.osError!.errorCode == 7) {
        throw ServerException(ErrorResponseModel(message: "Check your connection"));
      } else {
        throw ServerException(ErrorResponseModel(message: "Something went Wrong"));
      }
    }
  }
}

class ServerException implements Exception {
  final ErrorResponseModel errorResponseModel;

  ServerException(this.errorResponseModel);
}

