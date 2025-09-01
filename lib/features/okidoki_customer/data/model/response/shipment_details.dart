// To parse this JSON data, do
//
//     final shipmentDetailsResponse = shipmentDetailsResponseFromJson(jsonString);

import 'dart:convert';

ShipmentDetailsResponse shipmentDetailsResponseFromJson(String str) => ShipmentDetailsResponse.fromJson(json.decode(str));

String shipmentDetailsResponseToJson(ShipmentDetailsResponse data) => json.encode(data.toJson());

class ShipmentDetailsResponse {
  int status;
  int errorCode;
  String message;
  List<ShipmentDatum> shipmentData;

  ShipmentDetailsResponse({
    required this.status,
    required this.errorCode,
    required this.message,
    required this.shipmentData,
  });

  factory ShipmentDetailsResponse.fromJson(Map<String, dynamic> json) => ShipmentDetailsResponse(
    status: json["status"],
    errorCode: json["errorCode"],
    message: json["message"],
    shipmentData: List<ShipmentDatum>.from(json["shipmentData"].map((x) => ShipmentDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "errorCode": errorCode,
    "message": message,
    "shipmentData": List<dynamic>.from(shipmentData.map((x) => x.toJson())),
  };
}

class ShipmentDatum {
  String shipmentId;
  String shipmentNo;
  String shipmentCustomerDoNo;
  DateTime shipmentStartDatetime;
  DateTime shipmentEndDatetime;
  String shipmentSpendTime;
  String customerId;
  String customerName;
  String shippingPointId;
  String shippingPointName;
  String pickupLocationName;
  DateTime pickupArrivalDatetime;
  DateTime pickupDepartureDatetime;
  String deliveryLocationName;
  DateTime deliveryArrivalDatetime;
  DateTime deliveryDepartureDatetime;
  DateTime shipmentCreatedAt;
  String shipmentCreatedBy;
  String shipmentStatus;
  DateTime shipmentAttendedAt;
  dynamic shipmentAttendedBy;
  String vehicleTypeName;
  dynamic vehicleId;
  dynamic vehicleNo;
  dynamic driverId;
  dynamic driverName;
  dynamic shipperName;
  String shipmentType;
  dynamic cargoType;
  dynamic salesPersonName;
  String shipmentRemarks;
  String shipmentCbm;
  String shipmentWeight;

  ShipmentDatum({
    required this.shipmentId,
    required this.shipmentNo,
    required this.shipmentCustomerDoNo,
    required this.shipmentStartDatetime,
    required this.shipmentEndDatetime,
    required this.shipmentSpendTime,
    required this.customerId,
    required this.customerName,
    required this.shippingPointId,
    required this.shippingPointName,
    required this.pickupLocationName,
    required this.pickupArrivalDatetime,
    required this.pickupDepartureDatetime,
    required this.deliveryLocationName,
    required this.deliveryArrivalDatetime,
    required this.deliveryDepartureDatetime,
    required this.shipmentCreatedAt,
    required this.shipmentCreatedBy,
    required this.shipmentStatus,
    required this.shipmentAttendedAt,
    required this.shipmentAttendedBy,
    required this.vehicleTypeName,
    required this.vehicleId,
    required this.vehicleNo,
    required this.driverId,
    required this.driverName,
    required this.shipperName,
    required this.shipmentType,
    required this.cargoType,
    required this.salesPersonName,
    required this.shipmentRemarks,
    required this.shipmentCbm,
    required this.shipmentWeight,
  });

  factory ShipmentDatum.fromJson(Map<String, dynamic> json) => ShipmentDatum(
    shipmentId: json["shipment_id"],
    shipmentNo: json["shipment_no"],
    shipmentCustomerDoNo: json["shipment_customer_do_no"],
    shipmentStartDatetime: DateTime.parse(json["shipment_start_datetime"]),
    shipmentEndDatetime: DateTime.parse(json["shipment_end_datetime"]),
    shipmentSpendTime: json["shipment_spend_time"],
    customerId: json["customer_id"],
    customerName: json["customer_name"],
    shippingPointId: json["shipping_point_id"],
    shippingPointName: json["shipping_point_name"],
    pickupLocationName: json["pickup_location_name"],
    pickupArrivalDatetime: DateTime.parse(json["pickup_arrival_datetime"]),
    pickupDepartureDatetime: DateTime.parse(json["pickup_departure_datetime"]),
    deliveryLocationName: json["delivery_location_name"],
    deliveryArrivalDatetime: DateTime.parse(json["delivery_arrival_datetime"]),
    deliveryDepartureDatetime: DateTime.parse(json["delivery_departure_datetime"]),
    shipmentCreatedAt: DateTime.parse(json["shipment_created_at"]),
    shipmentCreatedBy: json["shipment_created_by"],
    shipmentStatus: json["shipment_status"],
    shipmentAttendedAt: DateTime.parse(json["shipment_attended_at"]),
    shipmentAttendedBy: json["shipment_attended_by"],
    vehicleTypeName: json["vehicle_type_name"],
    vehicleId: json["vehicle_id"],
    vehicleNo: json["vehicle_no"],
    driverId: json["driver_id"],
    driverName: json["driver_name"],
    shipperName: json["shipper_name"],
    shipmentType: json["shipment_type"],
    cargoType: json["cargo_type"],
    salesPersonName: json["sales_person_name"],
    shipmentRemarks: json["shipment_remarks"],
    shipmentCbm: json["shipment_cbm"],
    shipmentWeight: json["shipment_weight"],
  );

  Map<String, dynamic> toJson() => {
    "shipment_id": shipmentId,
    "shipment_no": shipmentNo,
    "shipment_customer_do_no": shipmentCustomerDoNo,
    "shipment_start_datetime": shipmentStartDatetime.toIso8601String(),
    "shipment_end_datetime": shipmentEndDatetime.toIso8601String(),
    "shipment_spend_time": shipmentSpendTime,
    "customer_id": customerId,
    "customer_name": customerName,
    "shipping_point_id": shippingPointId,
    "shipping_point_name": shippingPointName,
    "pickup_location_name": pickupLocationName,
    "pickup_arrival_datetime": pickupArrivalDatetime.toIso8601String(),
    "pickup_departure_datetime": pickupDepartureDatetime.toIso8601String(),
    "delivery_location_name": deliveryLocationName,
    "delivery_arrival_datetime": deliveryArrivalDatetime.toIso8601String(),
    "delivery_departure_datetime": deliveryDepartureDatetime.toIso8601String(),
    "shipment_created_at": shipmentCreatedAt.toIso8601String(),
    "shipment_created_by": shipmentCreatedBy,
    "shipment_status": shipmentStatus,
    "shipment_attended_at": shipmentAttendedAt.toIso8601String(),
    "shipment_attended_by": shipmentAttendedBy,
    "vehicle_type_name": vehicleTypeName,
    "vehicle_id": vehicleId,
    "vehicle_no": vehicleNo,
    "driver_id": driverId,
    "driver_name": driverName,
    "shipper_name": shipperName,
    "shipment_type": shipmentType,
    "cargo_type": cargoType,
    "sales_person_name": salesPersonName,
    "shipment_remarks": shipmentRemarks,
    "shipment_cbm": shipmentCbm,
    "shipment_weight": shipmentWeight,
  };
}
