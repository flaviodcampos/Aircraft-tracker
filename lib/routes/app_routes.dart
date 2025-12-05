import 'package:tracker/models/aircraft.dart';
import 'package:tracker/models/mission.dart';

class MissionArguments {
  late Mission mission;
  late String token;

  MissionArguments(this.mission, this.token);
}

class AircraftArguments {
  late Aircraft aircraft;
  late String token;

  AircraftArguments(this.aircraft, this.token);
}

class AppRoutes {

  static const HOME = '/';
  static const MISSIONLIST_VIEW = '/missionlist_view';
  static const LOGIN_VIEW = '/login_view';
  static const MISSION_VIEW = '/mission_view';
  static const TRACKINGMISSION_VIEW = '/trackingmission_view';
  static const AIRCRAFT_VIEW = '/aircraft_view';
  static const AIRCRAFTSLIST_VIEW = '/aircraftslist_view';
  static const TRACKINGAIRCRAFT_VIEW = '/trackingaircraft_view';

}