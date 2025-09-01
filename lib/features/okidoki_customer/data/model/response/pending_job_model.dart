//
// import 'dart:convert';
//
// PendingJobResponse pendingJobResponseFromJson(String str) => PendingJobResponse.fromJson(json.decode(str));
//
// String pendingJobResponseToJson(PendingJobResponse data) => json.encode(data.toJson());
//
// class PendingJobResponse {
//   int status;
//   int errorCode;
//   String message;
//   List<ShipmentDatum> shipmentData;
//
//   PendingJobResponse({
//     required this.status,
//     required this.errorCode,
//     required this.message,
//     required this.shipmentData,
//   });
//
//   factory PendingJobResponse.fromJson(Map<String, dynamic> json) => PendingJobResponse(
//     status: json["status"],
//     errorCode: json["errorCode"],
//     message: json["message"],
//     shipmentData: List<ShipmentDatum>.from(json["shipmentData"].map((x) => ShipmentDatum.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "status": status,
//     "errorCode": errorCode,
//     "message": message,
//     "shipmentData": List<dynamic>.from(shipmentData.map((x) => x.toJson())),
//   };
// }
//
// class ShipmentDatum {
//   String shipmentId;
//   String shipmentNo;
//   String shipmentCustomerDoNo;
//   String customerId;
//   String customerName;
//   String shippingPointId;
//   String shippingPointName;
//   String pickupLocationName;
//   DateTime pickupArrivalDatetime;
//   String deliveryLocationName;
//   DateTime deliveryDepartureDatetime;
//   DateTime shipmentCreatedAt;
//   String shipmentTmsShpStatus;
//   String shipmentCreatedBy;
//   String vehicleTypeName;
//
//   ShipmentDatum({
//     required this.shipmentId,
//     required this.shipmentNo,
//     required this.shipmentCustomerDoNo,
//     required this.customerId,
//     required this.customerName,
//     required this.shippingPointId,
//     required this.shippingPointName,
//     required this.pickupLocationName,
//     required this.pickupArrivalDatetime,
//     required this.deliveryLocationName,
//     required this.deliveryDepartureDatetime,
//     required this.shipmentCreatedAt,
//     required this.shipmentTmsShpStatus,
//     required this.shipmentCreatedBy,
//     required this.vehicleTypeName,
//   });
//
//   factory ShipmentDatum.fromJson(Map<String, dynamic> json) => ShipmentDatum(
//     shipmentId: json["shipment_id"],
//     shipmentNo: json["shipment_no"],
//     shipmentCustomerDoNo: json["shipment_customer_do_no"],
//     customerId: json["customer_id"],
//     customerName: json["customer_name"],
//     shippingPointId: json["shipping_point_id"],
//     shippingPointName: json["shipping_point_name"],
//     pickupLocationName: json["pickup_location_name"],
//     pickupArrivalDatetime: DateTime.parse(json["pickup_arrival_datetime"]),
//     deliveryLocationName: json["delivery_location_name"],
//     deliveryDepartureDatetime: DateTime.parse(json["delivery_departure_datetime"]),
//     shipmentCreatedAt: DateTime.parse(json["shipment_created_at"]),
//     shipmentTmsShpStatus: json["shipment_tms_shp_status"],
//     shipmentCreatedBy: json["shipment_created_by"],
//     vehicleTypeName: json["vehicle_type_name"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "shipment_id": shipmentId,
//     "shipment_no": shipmentNo,
//     "shipment_customer_do_no": shipmentCustomerDoNo,
//     "customer_id": customerId,
//     "customer_name": customerName,
//     "shipping_point_id": shippingPointId,
//     "shipping_point_name": shippingPointName,
//     "pickup_location_name": pickupLocationName,
//     "pickup_arrival_datetime": pickupArrivalDatetime.toIso8601String(),
//     "delivery_location_name": deliveryLocationName,
//     "delivery_departure_datetime": deliveryDepartureDatetime.toIso8601String(),
//     "shipment_created_at": shipmentCreatedAt.toIso8601String(),
//     "shipment_tms_shp_status": shipmentTmsShpStatus,
//     "shipment_created_by": shipmentCreatedBy,
//     "vehicle_type_name": vehicleTypeName,
//   };
// }


// To parse this JSON data, do
//
//     final pendingJobResponse = pendingJobResponseFromJson(jsonString);

import 'dart:convert';

PendingJobResponse pendingJobResponseFromJson(String str) => PendingJobResponse.fromJson(json.decode(str));

String pendingJobResponseToJson(PendingJobResponse data) => json.encode(data.toJson());

class PendingJobResponse {
  int status;
  int errorCode;
  String message;
  List<ShipmentDatum> shipmentData;

  PendingJobResponse({
    required this.status,
    required this.errorCode,
    required this.message,
    required this.shipmentData,
  });

  factory PendingJobResponse.fromJson(Map<String, dynamic> json) => PendingJobResponse(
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
  String customerId;
  String customerName;
  String shippingPointId;
  String shippingPointName;
  String pickupLocationName;
  DateTime pickupArrivalDatetime;
  String deliveryLocationName;
  DateTime deliveryDepartureDatetime;
  DateTime shipmentCreatedAt;
  String shipmentStatus;
  String shipmentCreatedBy;
  String vehicleTypeName;
  PendingCount pendingCount;
  AttendedCount attendedCount;
  IntransitCount intransitCount;
  CompletedCount completedCount;

  ShipmentDatum({
    required this.shipmentId,
    required this.shipmentNo,
    required this.shipmentCustomerDoNo,
    required this.customerId,
    required this.customerName,
    required this.shippingPointId,
    required this.shippingPointName,
    required this.pickupLocationName,
    required this.pickupArrivalDatetime,
    required this.deliveryLocationName,
    required this.deliveryDepartureDatetime,
    required this.shipmentCreatedAt,
    required this.shipmentStatus,
    required this.shipmentCreatedBy,
    required this.vehicleTypeName,
    required this.pendingCount,
    required this.attendedCount,
    required this.intransitCount,
    required this.completedCount,
  });

  factory ShipmentDatum.fromJson(Map<String, dynamic> json) => ShipmentDatum(
    shipmentId: json["shipment_id"],
    shipmentNo: json["shipment_no"],
    shipmentCustomerDoNo: json["shipment_customer_do_no"],
    customerId: json["customer_id"],
    customerName: json["customer_name"],
    shippingPointId: json["shipping_point_id"],
    shippingPointName: json["shipping_point_name"],
    pickupLocationName: json["pickup_location_name"],
    pickupArrivalDatetime: DateTime.parse(json["pickup_arrival_datetime"]),
    deliveryLocationName: json["delivery_location_name"],
    deliveryDepartureDatetime: DateTime.parse(json["delivery_departure_datetime"]),
    shipmentCreatedAt: DateTime.parse(json["shipment_created_at"]),
    shipmentStatus: json["shipment_status"],
    shipmentCreatedBy: json["shipment_created_by"],
    vehicleTypeName: json["vehicle_type_name"],
    pendingCount: PendingCount.fromJson(json["pending_count"]),
    attendedCount: AttendedCount.fromJson(json["attended_count"]),
    intransitCount: IntransitCount.fromJson(json["intransit_count"]),
    completedCount: CompletedCount.fromJson(json["completed_count"]),
  );

  Map<String, dynamic> toJson() => {
    "shipment_id": shipmentId,
    "shipment_no": shipmentNo,
    "shipment_customer_do_no": shipmentCustomerDoNo,
    "customer_id": customerId,
    "customer_name": customerName,
    "shipping_point_id": shippingPointId,
    "shipping_point_name": shippingPointName,
    "pickup_location_name": pickupLocationName,
    "pickup_arrival_datetime": pickupArrivalDatetime.toIso8601String(),
    "delivery_location_name": deliveryLocationName,
    "delivery_departure_datetime": deliveryDepartureDatetime.toIso8601String(),
    "shipment_created_at": shipmentCreatedAt.toIso8601String(),
    "shipment_status": shipmentStatus,
    "shipment_created_by": shipmentCreatedBy,
    "vehicle_type_name": vehicleTypeName,
    "pending_count": pendingCount.toJson(),
    "attended_count": attendedCount.toJson(),
    "intransit_count": intransitCount.toJson(),
    "completed_count": completedCount.toJson(),
  };
}

class AttendedCount {
  String attendedCount;

  AttendedCount({
    required this.attendedCount,
  });

  factory AttendedCount.fromJson(Map<String, dynamic> json) => AttendedCount(
    attendedCount: json["attended_count"],
  );

  Map<String, dynamic> toJson() => {
    "attended_count": attendedCount,
  };
}

class CompletedCount {
  String completedCount;

  CompletedCount({
    required this.completedCount,
  });

  factory CompletedCount.fromJson(Map<String, dynamic> json) => CompletedCount(
    completedCount: json["completed_count"],
  );

  Map<String, dynamic> toJson() => {
    "completed_count": completedCount,
  };
}

class IntransitCount {
  String intransitCount;

  IntransitCount({
    required this.intransitCount,
  });

  factory IntransitCount.fromJson(Map<String, dynamic> json) => IntransitCount(
    intransitCount: json["intransit_count"],
  );

  Map<String, dynamic> toJson() => {
    "intransit_count": intransitCount,
  };
}

class PendingCount {
  String pendingCount;

  PendingCount({
    required this.pendingCount,
  });

  factory PendingCount.fromJson(Map<String, dynamic> json) => PendingCount(
    pendingCount: json["pending_count"],
  );

  Map<String, dynamic> toJson() => {
    "pending_count": pendingCount,
  };
}
