import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:tracker/api/login/login_api.dart';
import 'package:tracker/api/mission/mission_api.dart';
import 'package:tracker/models/mission.dart';
import 'package:tracker/models/tracking.dart';
import 'package:tracker/routes/app_routes.dart';
import 'package:wakelock/wakelock.dart';

class TrackingMissionView extends StatelessWidget {
  TrackingMissionView({Key? key}) : super(key: key);

  final Location location = Location();
  late MissionArguments arguments;
  late Mission mission;

  @override
  Widget build(BuildContext context) {
    Wakelock.enable();
    arguments = ModalRoute.of(context)!.settings.arguments as MissionArguments;
    mission = arguments.mission;

    return Scaffold(
      appBar: AppBar(
          title: const Text('Rastreando missão'),
          automaticallyImplyLeading: false),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StreamBuilder(
              //Stream method for location updates
              stream: location.onLocationChanged,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.waiting) {
                  var data = snapshot.data as LocationData;
                  Tracking tracking = Tracking(
                      latitude: data.latitude,
                      longitude: data.longitude,
                      time: data.time!.toInt(),
                      altitude: data.altitude,
                      accuracy: data.accuracy,
                      speed: data.speed,
                      speedAccuracy: data.speedAccuracy,
                      heading: data.heading);
                  //if (tracking.accuracy! <= 50.0) {
                    sendLocation(tracking);
                  //}
                  return Card(
                      child: ListTile(
                          leading: const CircleAvatar(
                              child: Icon(Icons.airplanemode_active)),
                          title: Text(mission.origin.name +
                              ' - ' +
                              mission.destination.name),
                          subtitle: Text('Latitude: ' +
                              data.latitude.toString() +
                              '\nLongitude: ' +
                              data.longitude.toString() +
                              '\nAcurácia: ' +
                              data.accuracy!.toStringAsFixed(2) +
                              'm'),
                          trailing: Text(
                              (data.speed! * 3.6).toStringAsFixed(2) +
                                  'Km/h')));
                  //Falta salvar os dados na API
                } else {
                  return const Center(
                    child: Text("Aguardando informações de GPS"),
                  );
                }
              },
            ),
            ElevatedButton(
                onPressed: () async {
                  bool missionEnded = await MissionAPI.setStatus(
                      mission.id, arguments.token, "completed");
                  if (missionEnded) {
                    Wakelock.disable();
                    Navigator.popUntil(
                        context, ModalRoute.withName('/missionlist_view'));
                  }
                },
                child: const Text('Encerrar Rastreamento'))
          ],
        ),
      ),
    );
  }

  void sendLocation(Tracking tracking) async {
    bool isExpired =
        await MissionAPI.sendLocation(mission.id, arguments.token, tracking);

    if (isExpired) {
      String? newToken = await LoginApi.tokenRenew();
      if (newToken != '') {
        arguments.token = newToken;
      }
    }
  }
}
