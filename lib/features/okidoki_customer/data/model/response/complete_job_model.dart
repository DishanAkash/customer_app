import 'dart:convert';

CompleteJobResponse completeJobResponseFromJson(String str) =>
    CompleteJobResponse.fromJson(json.decode(str));

String completeJobResponseToJson(CompleteJobResponse data) =>
    json.encode(data.toJson());

class CompleteJobResponse {
  int status;
  int errorCode;
  String message;
  List<ShipmentDatum> shipmentData;

  CompleteJobResponse({
    required this.status,
    required this.errorCode,
    required this.message,
    required this.shipmentData,
  });

  factory CompleteJobResponse.fromJson(Map<String, dynamic> json) =>
      CompleteJobResponse(
        status: json["status"],
        errorCode: json["errorCode"],
        message: json["message"],
        shipmentData: List<ShipmentDatum>.from(
            json["shipmentData"].map((x) => ShipmentDatum.fromJson(x))),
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
  DateTime? shipmentStartDatetime;
  DateTime? shipmentEndDatetime;
  dynamic shipmentSpendTime;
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
  String vehicleId;
  String vehicleNo;
  String driverId;
  String driverName;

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
    required this.deliveryLocationName,
    required this.deliveryDepartureDatetime,
    required this.shipmentCreatedAt,
    required this.shipmentStatus,
    required this.shipmentCreatedBy,
    required this.vehicleTypeName,
    required this.vehicleId,
    required this.vehicleNo,
    required this.driverId,
    required this.driverName,
  });

  factory ShipmentDatum.fromJson(Map<String, dynamic> json) => ShipmentDatum(
        shipmentId: json["shipment_id"],
        shipmentNo: json["shipment_no"],
        shipmentCustomerDoNo: json["shipment_customer_do_no"],
        shipmentStartDatetime: json["shipment_start_datetime"] != null
            ? DateTime.parse(json["shipment_start_datetime"])
            : null,
        shipmentEndDatetime: json["shipment_end_datetime"] != null
            ? DateTime.parse(json["shipment_end_datetime"])
            : null,
        shipmentSpendTime: json["shipment_spend_time"],
        customerId: json["customer_id"],
        customerName: json["customer_name"],
        shippingPointId: json["shipping_point_id"],
        shippingPointName: json["shipping_point_name"],
        pickupLocationName: json["pickup_location_name"],
        pickupArrivalDatetime: DateTime.parse(json["pickup_arrival_datetime"]),
        deliveryLocationName: json["delivery_location_name"],
        deliveryDepartureDatetime:
            DateTime.parse(json["delivery_departure_datetime"]),
        shipmentCreatedAt: DateTime.parse(json["shipment_created_at"]),
        shipmentStatus: json["shipment_status"],
        shipmentCreatedBy: json["shipment_created_by"],
        vehicleTypeName: json["vehicle_type_name"],
        vehicleId: json["vehicle_id"],
        vehicleNo: json["vehicle_no"],
        driverId: json["driver_id"],
        driverName: json["driver_name"],
      );

  Map<String, dynamic> toJson() => {
        "shipment_id": shipmentId,
        "shipment_no": shipmentNo,
        "shipment_customer_do_no": shipmentCustomerDoNo,
        "shipment_start_datetime": shipmentStartDatetime?.toIso8601String(),
        "shipment_end_datetime": shipmentEndDatetime?.toIso8601String(),
        "shipment_spend_time": shipmentSpendTime,
        "customer_id": customerId,
        "customer_name": customerName,
        "shipping_point_id": shippingPointId,
        "shipping_point_name": shippingPointName,
        "pickup_location_name": pickupLocationName,
        "pickup_arrival_datetime": pickupArrivalDatetime.toIso8601String(),
        "delivery_location_name": deliveryLocationName,
        "delivery_departure_datetime":
            deliveryDepartureDatetime.toIso8601String(),
        "shipment_created_at": shipmentCreatedAt.toIso8601String(),
        "shipment_status": shipmentStatus,
        "shipment_created_by": shipmentCreatedBy,
        "vehicle_type_name": vehicleTypeName,
        "vehicle_id": vehicleId,
        "vehicle_no": vehicleNo,
        "driver_id": driverId,
        "driver_name": driverName,
      };
}
