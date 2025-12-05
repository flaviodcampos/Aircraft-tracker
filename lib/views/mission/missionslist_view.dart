import 'package:flutter/material.dart';
import 'package:tracker/api/mission/mission_api.dart';
import 'package:tracker/models/mission.dart';
import 'package:tracker/api/mission/missionapi_response.dart';
import 'package:tracker/models/user.dart';
import 'package:tracker/components/mission_tile.dart';

import '../../routes/app_routes.dart';

class MissionsListView extends StatefulWidget {
  const MissionsListView({Key? key}) : super(key: key);

  @override
  State<MissionsListView> createState() => _MissionsListViewState();
}

class _MissionsListViewState extends State<MissionsListView> {
  static Text title = Text('Lista de missões');

  Future<List<Mission>> _getMissions(String token) async {
    MissionApiResponse response = await MissionAPI.getMissions(token);
    return response.getMissions();
  }

  Future<Future<List<Mission>>> _refreshMissions(
      BuildContext context, String token) async {
    setState(() {});
    return _getMissions(token);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final User userAPI = ModalRoute.of(context)!.settings.arguments as User;
    String? nameUser = userAPI.user.name;
    title = Text('Lista de missões de $nameUser');
  }

  @override
  Widget build(BuildContext context) {
    final User user = ModalRoute.of(context)!.settings.arguments as User;

    return Scaffold(
      appBar: AppBar(title: title, automaticallyImplyLeading: false),
      body: RefreshIndicator(
          onRefresh: () => _refreshMissions(context, user.accessToken),
          child: FutureBuilder(
            future: _getMissions(user.accessToken),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.data == null) {
                return const Center(
                  child: Text("Carregando missões..."),
                );
              } else {
                return ListView.builder(
                  itemCount: snapshot.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    return MissionTile(
                        mission:
                            snapshot.data[snapshot.data.length - index - 1],
                        token: user.accessToken);
                  },
                );
              }
            },
          )),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context)
              .pushNamed(AppRoutes.AIRCRAFTSLIST_VIEW, arguments: user);
        },
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.navigation),
        label: const Text('Rastreamento Imediato'),
      ),
    );
  }
}
