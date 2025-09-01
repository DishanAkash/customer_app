
import 'dart:convert';

ErrorResponseModel errorResponseModelFromJson(String str) =>
    ErrorResponseModel.fromJson(json.decode(str));

String errorResponseModelToJson(ErrorResponseModel data) =>
    json.encode(data.toJson());

class ErrorResponseModel {
  int? status;
  int? errorCode;
  String? message;
  String? shipmentData;

  ErrorResponseModel({
    this.status,
    this.errorCode,
    this.message,
    this.shipmentData,
  });

  factory ErrorResponseModel.fromJson(Map<String, dynamic> json) =>
      ErrorResponseModel(
        status: json["status"],
        errorCode: json["errorCode"],
        message: json["message"],
        shipmentData: json["shipmentData"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errorCode": errorCode,
    "message": message,
    "shipmentData": shipmentData,
  };
}