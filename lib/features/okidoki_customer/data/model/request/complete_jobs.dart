
import 'dart:convert';

CompleteShipmentRequest completeShipmentRequestFromJson(String str) => CompleteShipmentRequest.fromJson(json.decode(str));

String completeShipmentRequestToJson(CompleteShipmentRequest data) => json.encode(data.toJson());

class CompleteShipmentRequest {
  String customerId;
  String shippingPointId;

  CompleteShipmentRequest({
    required this.customerId,
    required this.shippingPointId,
  });

  factory CompleteShipmentRequest.fromJson(Map<String, dynamic> json) => CompleteShipmentRequest(
    customerId: json["customer_id"],
    shippingPointId: json["shipping_point_id"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "shipping_point_id": shippingPointId,
  };
}
