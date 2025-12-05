// To parse this JSON data, do
//
//     final missionApi = missionApiFromJson(jsonString);

// https://app.quicktype.io/


List<Mission> missionListFromJson(List<dynamic> parsedJson) {
  List<Mission> list = parsedJson.map((i) => Mission.fromJson(i)).toList();
  return list;
}

class Mission {
  Mission({
    required this.id,
    required this.scheduled,
    required this.origin,
    required this.destination,
    required this.status,
    required this.aircraft,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;
  int scheduled;
  Destination origin;
  Destination destination;
  String status;
  String aircraft;
  Description description;
  int createdAt;
  int updatedAt;

  factory Mission.fromJson(Map<String, dynamic> json) => Mission(
    id: json["id"],
    scheduled: json["scheduled"],
    origin: Destination.fromJson(json["origin"]),
    destination: Destination.fromJson(json["destination"]),
    status: json["status"],
    aircraft: json["aircraft"],
    description: Description.fromJson(json["description"]),
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "scheduled": scheduled,
    "origin": origin.toJson(),
    "destination": destination.toJson(),
    "status": status,
    "aircraft": aircraft,
    "description": description.toJson(),
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class Description {
  Description({
    required this.goal,
    required this.pilots,
  });

  String goal;
  String pilots;

  factory Description.fromJson(Map<String, dynamic> json) => Description(
    goal: json["goal"],
    pilots: json["pilots"],
  );

  Map<String, dynamic> toJson() => {
    "goal": goal,
    "pilots": pilots,
  };
}

class Destination {
  Destination({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  String name;
  double latitude;
  double longitude;

  factory Destination.fromJson(Map<String, dynamic> json) => Destination(
    name: json["name"],
    latitude: json["latitude"].toDouble(),
    longitude: json["longitude"].toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "latitude": latitude,
    "longitude": longitude,
  };
}
