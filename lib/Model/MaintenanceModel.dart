// To parse this JSON data, do
//
//     final maintenanceModel = maintenanceModelFromJson(jsonString);

import 'dart:convert';

MaintenanceModel maintenanceModelFromJson(String str) => MaintenanceModel.fromJson(json.decode(str));

String maintenanceModelToJson(MaintenanceModel data) => json.encode(data.toJson());

class MaintenanceModel {
  String status;
  Data data;
  String message;

  MaintenanceModel({
    required this.status,
    required this.data,
    required this.message,
  });

  factory MaintenanceModel.fromJson(Map<String, dynamic> json) => MaintenanceModel(
    status: json["status"],
    data: Data.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data.toJson(),
    "message": message,
  };
}

class Data {
  List<Setting> settings;

  Data({
    required this.settings,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    settings: List<Setting>.from(json["settings"].map((x) => Setting.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "settings": List<dynamic>.from(settings.map((x) => x.toJson())),
  };
}

class Setting {
  int id;
  String appName;
  int maintenance;
  dynamic maintenanceReason;
  DateTime createdAt;
  DateTime updatedAt;

  Setting({
    required this.id,
    required this.appName,
    required this.maintenance,
    required this.maintenanceReason,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Setting.fromJson(Map<String, dynamic> json) => Setting(
    id: json["id"],
    appName: json["app_name"],
    maintenance: json["maintenance"],
    maintenanceReason: json["maintenance_reason"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "app_name": appName,
    "maintenance": maintenance,
    "maintenance_reason": maintenanceReason,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
