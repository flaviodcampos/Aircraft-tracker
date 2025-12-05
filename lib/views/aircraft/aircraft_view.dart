import 'package:flutter/material.dart';
import 'package:tracker/models/aircraft.dart';
import 'package:tracker/routes/app_routes.dart';

class AircraftView extends StatefulWidget {
  const AircraftView({Key? key}) : super(key: key);

  @override
  State<AircraftView> createState() => _AircraftViewState();
}

class _AircraftViewState extends State<AircraftView> {
  final _form = GlobalKey<FormState>();
  final Map<String, String> _formData = {};

  void _loadFormData(Aircraft aircraft) {
    _formData['prefix'] = aircraft.prefix;
    _formData['model'] = aircraft.model;
    _formData['description'] = aircraft.description;
  }

  @override
  Widget build(BuildContext context) {
    final AircraftArguments arguments =
        ModalRoute.of(context)!.settings.arguments as AircraftArguments;
    final Aircraft aircraft = arguments.aircraft;
    _loadFormData(aircraft);

    return Scaffold(
      appBar: AppBar(title: Text('Dados da aeronave')),
      body: Padding(
          padding: EdgeInsets.all(10),
          child: Form(
            key: _form,
            child: Column(
              children: <Widget>[
                TextFormField(
                  enabled: false,
                  initialValue: _formData['prefix'],
                  decoration: InputDecoration(labelText: 'Prefixo'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['prefix'] = value!,
                ),
                TextFormField(
                  enabled: false,
                  initialValue: _formData['model'],
                  decoration: InputDecoration(labelText: 'Modelo'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['model'] = value!,
                ),
                TextFormField(
                  enabled: false,
                  initialValue: _formData['description'],
                  decoration: InputDecoration(labelText: 'Descrição'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Campo não pode ser deixado em branco.';
                    }
                  },
                  onSaved: (value) => _formData['description'] = value!,
                ),
                ElevatedButton(
                    onPressed: () async {
                      Navigator.of(context).pushReplacementNamed(
                        AppRoutes.TRACKINGAIRCRAFT_VIEW,
                        arguments: arguments,
                      );
                    },
                    child: const Text('Iniciar Rastreamento')),
              ],
            ),
          )),
    );
  }
}
