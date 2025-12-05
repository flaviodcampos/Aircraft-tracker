// To parse this JSON data, do
//
//     final tracking = trackingFromJson(jsonString);
import 'dart:convert';

List<Tracking> trackingListFromJson(List<dynamic> parsedJson) {
  List<Tracking> list = parsedJson.map((i) => Tracking.fromJson(i)).toList();
  return list;
}

Tracking trackingFromJson(String str) => Tracking.fromJson(json.decode(str));

String trackingToJson(Tracking data) => json.encode(data.toJson());

class Tracking {
  Tracking({
    required this.latitude,
    required this.longitude,
    required this.time,
    required this.altitude,
    required this.accuracy,
    required this.speed,
    required this.speedAccuracy,
    required this.heading,
  });

  double? latitude;
  double? longitude;
  int? time;
  double? altitude;
  double? accuracy;
  double? speed;
  double? speedAccuracy;
  double? heading;

  factory Tracking.fromJson(Map<String, dynamic> json) =>
      Tracking(
        latitude: json["latitude"].toDouble(),
        longitude: json["longitude"].toDouble(),
        time: json["time"].toDouble(),
        altitude: json["altitude"].toDouble(),
        accuracy: json["accuracy"].toDouble(),
        speed: json["speed"].toDouble(),
        speedAccuracy: json["speed_accuracy"].toDouble(),
        heading: json["heading"].toDouble(),
      );

  Map<String, dynamic> toJson() =>
      {
        "latitude": latitude,
        "longitude": longitude,
        "time": time,
        "altitude": altitude,
        "accuracy": accuracy,
        "speed": speed,
        "speed_accuracy": speedAccuracy,
        "heading": heading,
      };
}