// To parse this JSON data, do
//
//     final pendingShipmentRequest = pendingShipmentRequestFromJson(jsonString);

import 'dart:convert';

PendingShipmentRequest pendingShipmentRequestFromJson(String str) => PendingShipmentRequest.fromJson(json.decode(str));

String pendingShipmentRequestToJson(PendingShipmentRequest data) => json.encode(data.toJson());

class PendingShipmentRequest {
  String customerId;
  String shippingPointId;

  PendingShipmentRequest({
    required this.customerId,
    required this.shippingPointId,
  });

  factory PendingShipmentRequest.fromJson(Map<String, dynamic> json) => PendingShipmentRequest(
    customerId: json["customer_id"],
    shippingPointId: json["shipping_point_id"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "shipping_point_id": shippingPointId,
  };
}
