import 'package:flutter/material.dart';
import 'package:tracker/api/aircraft/aircraft_api.dart';
import 'package:tracker/models/aircraft.dart';
import 'package:tracker/api/aircraft/aircraftapi_response.dart';
import 'package:tracker/models/user.dart';
import 'package:tracker/components/aircraft_tile.dart';

class AircraftsListView extends StatefulWidget {
  const AircraftsListView({Key? key}) : super(key: key);

  @override
  State<AircraftsListView> createState() => _AircraftsListViewState();
}

class _AircraftsListViewState extends State<AircraftsListView> {
  static Text title = Text('Lista de missões');

  Future<List<Aircraft>> _getAircrafts(String token) async {
    AircraftApiResponse response = await AircraftAPI.getAircrafts(token);
    return response.getAircrafts();
  }

  Future<Future<List<Aircraft>>> _refreshAircrafts(
      BuildContext context, String token) async {
    setState(() {});
    return _getAircrafts(token);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final User userAPI = ModalRoute.of(context)!.settings.arguments as User;
    String? nameUser = userAPI.user.name;
    title = Text('Lista de aeronaves de $nameUser');
  }

  @override
  Widget build(BuildContext context) {
    final User user = ModalRoute.of(context)!.settings.arguments as User;

    return Scaffold(
        appBar: AppBar(title: title, automaticallyImplyLeading: false),
        body: RefreshIndicator(
            onRefresh: () => _refreshAircrafts(context, user.accessToken),
            child: FutureBuilder(
              future: _getAircrafts(user.accessToken),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.data == null) {
                  return const Center(
                    child: Text("Carregando lista de aeronaves..."),
                  );
                } else {
                  return ListView.builder(
                    itemCount: snapshot.data.length,
                    itemBuilder: (BuildContext context, int index) {
                      return AircraftTile(
                          aircraft:
                          snapshot.data[snapshot.data.length - index - 1],
                          token: user.accessToken);
                    },
                  );
                }
              },
            )));
  }
}
