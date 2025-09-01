
import 'dart:convert';

IntransitsShipmentRequest intransitsShipmentRequestFromJson(String str) => IntransitsShipmentRequest.fromJson(json.decode(str));

String intransitsShipmentRequestToJson(IntransitsShipmentRequest data) => json.encode(data.toJson());

class IntransitsShipmentRequest {
  String customerId;
  String shippingPointId;

  IntransitsShipmentRequest({
    required this.customerId,
    required this.shippingPointId,
  });

  factory IntransitsShipmentRequest.fromJson(Map<String, dynamic> json) => IntransitsShipmentRequest(
    customerId: json["customer_id"],
    shippingPointId: json["shipping_point_id"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "shipping_point_id": shippingPointId,
  };
}
