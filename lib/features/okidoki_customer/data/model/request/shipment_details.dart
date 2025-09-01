import 'dart:convert';

ShipmentDetailsRequest shipmentDetailsRequestFromJson(String str) => ShipmentDetailsRequest.fromJson(json.decode(str));

String shipmentDetailsRequestToJson(ShipmentDetailsRequest data) => json.encode(data.toJson());

class ShipmentDetailsRequest {
  String customerId;
  String shippingPointId;
  String shipmentId;

  ShipmentDetailsRequest({
    required this.customerId,
    required this.shippingPointId,
    required this.shipmentId,
  });

  factory ShipmentDetailsRequest.fromJson(Map<String, dynamic> json) => ShipmentDetailsRequest(
    customerId: json["customer_id"],
    shippingPointId: json["shipping_point_id"],
    shipmentId: json["shipment_id"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "shipping_point_id": shippingPointId,
    "shipment_id": shipmentId,
  };
}
