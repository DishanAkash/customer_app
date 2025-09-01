// To parse this JSON data, do
//
//     final attendedShipmentRequest = attendedShipmentRequestFromJson(jsonString);

import 'dart:convert';

AttendedShipmentRequest attendedShipmentRequestFromJson(String str) => AttendedShipmentRequest.fromJson(json.decode(str));

String attendedShipmentRequestToJson(AttendedShipmentRequest data) => json.encode(data.toJson());

class AttendedShipmentRequest {
  String customerId;
  String shippingPointId;

  AttendedShipmentRequest({
    required this.customerId,
    required this.shippingPointId,
  });

  factory AttendedShipmentRequest.fromJson(Map<String, dynamic> json) => AttendedShipmentRequest(
    customerId: json["customer_id"],
    shippingPointId: json["shipping_point_id"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "shipping_point_id": shippingPointId,
  };
}
