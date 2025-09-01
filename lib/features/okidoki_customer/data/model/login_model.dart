// To parse this JSON data, do
//
//     final loggingResponse = loggingResponseFromJson(jsonString);

import 'dart:convert';

LoggingResponse loggingResponseFromJson(String str) => LoggingResponse.fromJson(json.decode(str));

String loggingResponseToJson(LoggingResponse data) => json.encode(data.toJson());

class LoggingResponse {
  int success;
  String token;
  UserData userData;
  List<dynamic> userMultiData;

  LoggingResponse({
    required this.success,
    required this.token,
    required this.userData,
    required this.userMultiData,
  });

  factory LoggingResponse.fromJson(Map<String, dynamic> json) => LoggingResponse(
    success: json["success"],
    token: json["token"],
    userData: UserData.fromJson(json["userData"]),
    userMultiData: List<dynamic>.from(json["userMultiData"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "token": token,
    "userData": userData.toJson(),
    "userMultiData": List<dynamic>.from(userMultiData.map((x) => x)),
  };
}

class UserData {
  String userId;
  String userName;
  String userEmail;
  String firstName;
  String lastName;
  String userGroupId;
  String userType;
  String customerId;
  String customerName;
  String shippingPointId;
  String shippingPointName;

  UserData({
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.firstName,
    required this.lastName,
    required this.userGroupId,
    required this.userType,
    required this.customerId,
    required this.customerName,
    required this.shippingPointId,
    required this.shippingPointName,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    userId: json["user_id"],
    userName: json["user_name"],
    userEmail: json["user_email"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    userGroupId: json["user_group_id"],
    userType: json["user_type"],
    customerId: json["customer_id"],
    customerName: json["customer_name"],
    shippingPointId: json["shipping_point_id"],
    shippingPointName: json["shipping_point_name"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "user_name": userName,
    "user_email": userEmail,
    "first_name": firstName,
    "last_name": lastName,
    "user_group_id": userGroupId,
    "user_type": userType,
    "customer_id": customerId,
    "customer_name": customerName,
    "shipping_point_id": shippingPointId,
    "shipping_point_name": shippingPointName,
  };
}
