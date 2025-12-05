import 'package:flutter/material.dart';
import 'package:tracker/api/mission/mission_api.dart';
import 'package:tracker/models/mission.dart';
import 'package:tracker/routes/app_routes.dart';

class MissionView extends StatefulWidget {
  const MissionView({Key? key}) : super(key: key);

  @override
  State<MissionView> createState() => _MissionViewState();
}

class _MissionViewState extends State<MissionView> {
  final _form = GlobalKey<FormState>();
  final Map<String, String> _formData = {};

  void _loadFormData(Mission mission) {
    _formData['origin'] = mission.origin.name;
    _formData['destination'] = mission.destination.name;
    _formData['description'] = mission.description.goal;
    _formData['status'] = mission.status;
  }

  @override
  Widget build(BuildContext context) {
    final MissionArguments arguments =
        ModalRoute.of(context)!.settings.arguments as MissionArguments;
    final Mission mission = arguments.mission;
    _loadFormData(mission);

    return Scaffold(
      appBar: AppBar(title: Text('Dados da missão')),
      body: Padding(
          padding: EdgeInsets.all(10),
          child: Form(
            key: _form,
            child: Column(
              children: <Widget>[
                TextFormField(
                  enabled: false,
                  initialValue: _formData['origin'],
                  decoration: InputDecoration(labelText: 'Origem'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['origin'] = value!,
                ),
                TextFormField(
                  enabled: false,
                  initialValue: _formData['destination'],
                  decoration: InputDecoration(labelText: 'Destino'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['destination'] = value!,
                ),
                TextFormField(
                  enabled: false,
                  initialValue: _formData['description'],
                  decoration: InputDecoration(labelText: 'Descrição da missão'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['description'] = value!,
                ),
                TextFormField(
                  enabled: false,
                  initialValue: _formData['status'],
                  decoration: InputDecoration(labelText: 'Status da missão'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['status'] = value!,
                ),
                ElevatedButton(
                    onPressed: () async {
                      /* Necessário colocar missão como started se não estiver
                      antes de passar para a próxima tela
                       */
                      bool missionStarted = false;
                      if (mission.status != 'started') {
                        missionStarted = await MissionAPI.setStatus(
                            mission.id, arguments.token, 'started');
                      } else {
                        missionStarted = true;
                      }

                      if (missionStarted) {
                        Navigator.of(context).pushReplacementNamed(
                          AppRoutes.TRACKINGMISSION_VIEW,
                          arguments: arguments,
                        );
                      }
                    },
                    child: const Text('Iniciar Rastreamento')),
              ],
            ),
          )),
    );
  }
}
