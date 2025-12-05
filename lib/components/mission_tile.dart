import 'package:flutter/material.dart';
import 'package:tracker/models/mission.dart';
import 'package:tracker/routes/app_routes.dart';

//Classe para tratar o item da lista de missões


class MissionTile extends StatefulWidget {
  const MissionTile({Key? key, required this.mission, required this.token}) : super(key: key);

  final Mission mission;
  final String token;

  @override
  State<MissionTile> createState() => _MissionTileState();
}

class _MissionTileState extends State<MissionTile> {
  @override
  Widget build(BuildContext context) {
    const avatar = CircleAvatar(child: Icon(Icons.airplanemode_active));
    return Card(
        child: ListTile(
            leading: avatar,
            title: Text(widget.mission.origin.name + ' - ' + widget.mission.destination.name),
            subtitle: Text(widget.mission.description.goal),
            onTap: () {
              Navigator.of(context).pushNamed(
                AppRoutes.MISSION_VIEW,
                arguments: MissionArguments(widget.mission, widget.token),
              );
            },
            trailing: Text(widget.mission.status)));
  }
}
