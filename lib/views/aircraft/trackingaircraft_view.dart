import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:tracker/api/login/login_api.dart';
import 'package:tracker/api/aircraft/aircraft_api.dart';
import 'package:tracker/models/aircraft.dart';
import 'package:tracker/models/tracking.dart';
import 'package:tracker/routes/app_routes.dart';
import 'package:wakelock/wakelock.dart';

class TrackingAircraftView extends StatelessWidget {
  TrackingAircraftView({Key? key}) : super(key: key);

  final Location location = Location();
  late AircraftArguments arguments;
  late Aircraft aircraft;

  @override
  Widget build(BuildContext context) {
    Wakelock.enable();
    arguments = ModalRoute.of(context)!.settings.arguments as AircraftArguments;
    aircraft = arguments.aircraft;

    return Scaffold(
      appBar: AppBar(
          title: const Text('Rastreando aeronave'),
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
                  if (tracking.accuracy! <= 15.0) {
                    sendLocation(tracking);
                  }
                  return Card(
                      child: ListTile(
                          leading: const CircleAvatar(
                              child: Icon(Icons.airplanemode_active)),
                          title: Text(aircraft.prefix),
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
                    Wakelock.disable();
                    Navigator.popUntil(
                        context, ModalRoute.withName('/missionlist_view'));
                  },
                child: const Text('Encerrar Rastreamento'))
          ],
        ),
      ),
    );
  }

  void sendLocation(Tracking tracking) async {
    bool isExpired =
    await AircraftAPI.sendLocation(aircraft.id, arguments.token, tracking);

    if (isExpired) {
      String? newToken = await LoginApi.tokenRenew();
      if (newToken != '') {
        arguments.token = newToken;
      }
    }
  }
}
