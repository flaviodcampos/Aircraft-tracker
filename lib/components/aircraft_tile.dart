import 'package:flutter/material.dart';
import 'package:tracker/models/aircraft.dart';
import 'package:tracker/routes/app_routes.dart';

//Classe para tratar o item da lista de aeronaves

class AircraftTile extends StatefulWidget {
  const AircraftTile({Key? key, required this.aircraft, required this.token})
      : super(key: key);

  final Aircraft aircraft;
  final String token;

  @override
  State<AircraftTile> createState() => _AircraftTileState();
}

class _AircraftTileState extends State<AircraftTile> {
  @override
  Widget build(BuildContext context) {
    const avatar = CircleAvatar(child: Icon(Icons.airplanemode_active));
    return Card(
        child: ListTile(
      leading: avatar,
      title: Text(widget.aircraft.prefix),
      subtitle: Text(widget.aircraft.description),
      onTap: () {
        Navigator.of(context).pushNamed(
          AppRoutes.AIRCRAFT_VIEW,
          arguments: AircraftArguments(widget.aircraft, widget.token),
        );
      },
    ));
  }
}
