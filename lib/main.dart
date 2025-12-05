import 'package:flutter/material.dart';
import 'package:tracker/routes/app_routes.dart';
import 'package:tracker/views/aircraft/aircraft_view.dart';
import 'package:tracker/views/aircraft/aircraftslist_view.dart';
import 'package:tracker/views/aircraft/trackingaircraft_view.dart';
import 'package:tracker/views/login/login_view.dart';
import 'package:tracker/views/mission/missionslist_view.dart';
import 'package:tracker/views/mission/mission_view.dart';
import 'package:tracker/views/mission/trackingmission_view.dart';

Future<void> main()  async {
  runApp(const LoginApp());
}

class LoginApp extends StatelessWidget {
  const LoginApp({Key? key}) : super(key: key);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
          title: 'Flutter Location',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          home: LoginView(),
          routes: {
            AppRoutes.MISSIONLIST_VIEW: (_) => MissionsListView(),
            AppRoutes.MISSION_VIEW: (_) => MissionView(),
            AppRoutes.TRACKINGMISSION_VIEW: (_) => TrackingMissionView(),
            AppRoutes.AIRCRAFTSLIST_VIEW: (_) => AircraftsListView(),
            AppRoutes.AIRCRAFT_VIEW: (_) => AircraftView(),
            AppRoutes.TRACKINGAIRCRAFT_VIEW: (_) => TrackingAircraftView(),
          }
    );
  }
}