// To parse this JSON data, do
//
//     final aircraft = aircraftFromJson(jsonString);

import 'dart:convert';

List<Aircraft> aircraftFromJson(String str) => List<Aircraft>.from(json.decode(str).map((x) => Aircraft.fromJson(x)));

List<Aircraft> aircraftListFromJson(List<dynamic> parsedJson) {
  List<Aircraft> list = parsedJson.map((i) => Aircraft.fromJson(i)).toList();
  return list;
}

String aircraftToJson(List<Aircraft> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Aircraft {
  Aircraft({
    required this.id,
    required this.model,
    required this.prefix,
    required this.acquired,
    required this.description,
    required this.serialNumber,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  String model;
  String prefix;
  DateTime acquired;
  String description;
  String serialNumber;
  int createdAt;
  int updatedAt;

  factory Aircraft.fromJson(Map<String, dynamic> json) => Aircraft(
    id: json["id"],
    model: json["model"],
    prefix: json["prefix"],
    acquired: DateTime.parse(json["acquired"]),
    description: json["description"],
    serialNumber: json["serial_number"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "model": model,
    "prefix": prefix,
    "acquired": "${acquired.year.toString().padLeft(4, '0')}-${acquired.month.toString().padLeft(2, '0')}-${acquired.day.toString().padLeft(2, '0')}",
    "description": description,
    "serial_number": serialNumber,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}
